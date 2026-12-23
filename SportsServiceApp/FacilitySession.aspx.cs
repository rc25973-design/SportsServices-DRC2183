using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SportsServiceApp
{
    public partial class FacilitySession : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["SportsDBConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
       

            if (!IsPostBack)
            {
                LoadFacilities();
                LoadSessions();
            }
        }

        private void LoadFacilities()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT FacilityID, FacilityName FROM SportsFacilities ORDER BY FacilityName";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                ddlFacility.DataSource = cmd.ExecuteReader();
                ddlFacility.DataTextField = "FacilityName";
                ddlFacility.DataValueField = "FacilityID";
                ddlFacility.DataBind();
            }
            ddlFacility.Items.Insert(0, new ListItem("-- Select Facility --", ""));
        }

        private void LoadSessions(string searchKeyword = "", string statusFilter = "ALL")
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT 
                        s.SessionID,
                        f.FacilityName,
                        s.SessionDate,
                        CONVERT(varchar(5), s.StartTime, 108) AS StartTime,
                        CONVERT(varchar(5), s.EndTime, 108) AS EndTime,
                        s.SessionType,
                        s.MaxSlots,
                        s.BookedSlots,
                        s.Status,
                        CAST(DATEDIFF(MINUTE, s.StartTime, s.EndTime) / 60.0 AS DECIMAL(10,2)) AS DurationHours,
                        CASE WHEN s.MaxSlots > 0 
                             THEN CAST((s.BookedSlots * 100.0) / s.MaxSlots AS DECIMAL(10,2)) 
                             ELSE 0 END AS UtilisationPct,
                        CAST((DATEDIFF(MINUTE, s.StartTime, s.EndTime) / 60.0) * f.HourlyRate AS DECIMAL(10,2)) AS EstRevenue
                    FROM FacilitySessions s
                    INNER JOIN SportsFacilities f ON s.FacilityID = f.FacilityID
                    WHERE (f.FacilityName LIKE @Search OR s.SessionType LIKE @Search)
                      AND (@Status = 'ALL' OR s.Status = @Status)
                    ORDER BY s.SessionDate DESC, s.StartTime ASC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                da.SelectCommand.Parameters.AddWithValue("@Search", "%" + searchKeyword + "%");
                da.SelectCommand.Parameters.AddWithValue("@Status", statusFilter);

                DataTable dt = new DataTable();
                da.Fill(dt);

                gvSessions.DataSource = dt;
                gvSessions.DataBind();

                int totalSessions = dt.Rows.Count;
                decimal sumUtil = 0;
                decimal totalRev = 0;

                foreach (DataRow row in dt.Rows)
                {
                    if (row["Status"].ToString() != "Cancelled")
                    {
                        sumUtil += Convert.ToDecimal(row["UtilisationPct"]);
                        totalRev += Convert.ToDecimal(row["EstRevenue"]);
                    }
                }

                lblTotalSessions.Text = totalSessions.ToString();
                lblAvgUtil.Text = totalSessions > 0 ? (sumUtil / totalSessions).ToString("N2") + "%" : "0.00%";
                lblTotalRevenue.Text = totalRev.ToString("N2");
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            TimeSpan start = TimeSpan.Parse(txtStartTime.Text);
            TimeSpan end = TimeSpan.Parse(txtEndTime.Text);
            if (end <= start)
            {
                ShowMessage("Error: End Time must be later than Start Time.", false);
                return;
            }

            int maxSlots = int.Parse(txtMaxSlots.Text);
            int bookedSlots = int.Parse(txtBookedSlots.Text);
            if (bookedSlots > maxSlots)
            {
                ShowMessage("Error: Booked Slots cannot exceed Max Slots.", false);
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd;
                    if (string.IsNullOrEmpty(hfSessionID.Value))
                    {
                        string insertQuery = @"INSERT INTO FacilitySessions 
                            (FacilityID, SessionDate, StartTime, EndTime, SessionType, MaxSlots, BookedSlots, Status)
                            VALUES (@FacilityID, @SessionDate, @StartTime, @EndTime, @SessionType, @MaxSlots, @BookedSlots, @Status)";
                        cmd = new SqlCommand(insertQuery, con);
                    }
                    else
                    {
                        string updateQuery = @"UPDATE FacilitySessions 
                            SET FacilityID = @FacilityID, SessionDate = @SessionDate, StartTime = @StartTime, 
                                EndTime = @EndTime, SessionType = @SessionType, MaxSlots = @MaxSlots, 
                                BookedSlots = @BookedSlots, Status = @Status
                            WHERE SessionID = @SessionID";
                        cmd = new SqlCommand(updateQuery, con);
                        cmd.Parameters.AddWithValue("@SessionID", int.Parse(hfSessionID.Value));
                    }

                    cmd.Parameters.AddWithValue("@FacilityID", int.Parse(ddlFacility.SelectedValue));
                    cmd.Parameters.AddWithValue("@SessionDate", DateTime.Parse(txtSessionDate.Text));
                    cmd.Parameters.AddWithValue("@StartTime", start);
                    cmd.Parameters.AddWithValue("@EndTime", end);
                    cmd.Parameters.AddWithValue("@SessionType", ddlSessionType.SelectedValue);
                    cmd.Parameters.AddWithValue("@MaxSlots", maxSlots);
                    cmd.Parameters.AddWithValue("@BookedSlots", bookedSlots);
                    cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                string actionText = string.IsNullOrEmpty(hfSessionID.Value) ? "added" : "updated";
                ShowMessage($"Success: Facility session has been {actionText} successfully!", true);
                ClearForm();
                LoadSessions(txtSearch.Text.Trim(), ddlFilterStatus.SelectedValue);
            }
            catch (Exception ex)
            {
                ShowMessage("Database Error: " + ex.Message, false);
            }
        }

        protected void gvSessions_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int sessionId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditSession")
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "SELECT * FROM FacilitySessions WHERE SessionID = @ID";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ID", sessionId);
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        hfSessionID.Value = dr["SessionID"].ToString();
                        ddlFacility.SelectedValue = dr["FacilityID"].ToString();
                        txtSessionDate.Text = Convert.ToDateTime(dr["SessionDate"]).ToString("yyyy-MM-dd");
                        txtStartTime.Text = TimeSpan.Parse(dr["StartTime"].ToString()).ToString(@"hh\:mm");
                        txtEndTime.Text = TimeSpan.Parse(dr["EndTime"].ToString()).ToString(@"hh\:mm");
                        ddlSessionType.SelectedValue = dr["SessionType"].ToString();
                        txtMaxSlots.Text = dr["MaxSlots"].ToString();
                        txtBookedSlots.Text = dr["BookedSlots"].ToString();
                        ddlStatus.SelectedValue = dr["Status"].ToString();

                        lblFormTitle.Text = "Update Facility Session (ID: " + sessionId + ")";
                        btnSave.Text = "Update Session";
                    }
                }
            }
            else if (e.CommandName == "DeleteSession")
            {
                try
                {
                    using (SqlConnection con = new SqlConnection(connStr))
                    {
                        string query = "DELETE FROM FacilitySessions WHERE SessionID = @ID";
                        SqlCommand cmd = new SqlCommand(query, con);
                        cmd.Parameters.AddWithValue("@ID", sessionId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                    ShowMessage("Success: Facility session deleted.", true);
                    LoadSessions(txtSearch.Text.Trim(), ddlFilterStatus.SelectedValue);
                }
                catch (SqlException ex)
                {
                    ShowMessage("Cannot delete: This session is linked to existing bookings. (" + ex.Message + ")", false);
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadSessions(txtSearch.Text.Trim(), ddlFilterStatus.SelectedValue);
        }

        protected void btnResetFilter_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlFilterStatus.SelectedValue = "ALL";
            LoadSessions();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
            lblMessage.Visible = false;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }

        private void ClearForm()
        {
            hfSessionID.Value = "";
            ddlFacility.SelectedIndex = 0;
            txtSessionDate.Text = "";
            txtStartTime.Text = "";
            txtEndTime.Text = "";
            ddlSessionType.SelectedIndex = 0;
            txtMaxSlots.Text = "";
            txtBookedSlots.Text = "0";
            ddlStatus.SelectedIndex = 0;
            lblFormTitle.Text = "Add New Facility Session";
            btnSave.Text = "Save Session";
        }

        private void ShowMessage(string message, bool isSuccess)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = isSuccess ? "alert alert-success d-block" : "alert alert-danger d-block";
            lblMessage.Visible = true;
        }
    }
}