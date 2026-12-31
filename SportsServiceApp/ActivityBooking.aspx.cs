using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SportsServiceApp
{
    public partial class ActivityBooking : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SportsDBConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Username"] != null)
            {
                lblStaffName.Text = Session["Username"].ToString().ToUpper();
            }

            if (!IsPostBack)
            {
                LoadSessions();
                LoadKPI();
                LoadBookings();
            }
        }

        private void LoadSessions()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"SELECT s.SessionID, 
                                 f.FacilityName + ' - ' + CONVERT(VARCHAR(10), s.SessionDate, 103) + ' (' + s.SessionType + ')' AS DisplayText
                                 FROM FacilitySessions s
                                 INNER JOIN SportsFacilities f ON s.FacilityID = f.FacilityID
                                 ORDER BY s.SessionDate ASC";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlSession.DataSource = dt;
                ddlSession.DataTextField = "DisplayText";
                ddlSession.DataValueField = "SessionID";
                ddlSession.DataBind();
                ddlSession.Items.Insert(0, new ListItem("-- Select Session --", ""));
            }
        }

        private void LoadKPI()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"SELECT 
                                 COUNT(*) AS TotalBookings,
                                 ISNULL(SUM(ParticipantsCount), 0) AS TotalParticipants,
                                 ISNULL(SUM(CASE WHEN BookingStatus = 'Confirmed' THEN TotalFee ELSE 0 END), 0) AS TotalRevenue
                                 FROM ActivityBookings";
                SqlCommand cmd = new SqlCommand(query, conn);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    lblTotalBookings.Text = dr["TotalBookings"].ToString();
                    lblTotalParticipants.Text = dr["TotalParticipants"].ToString();
                    lblTotalRevenue.Text = "RM " + Convert.ToDecimal(dr["TotalRevenue"]).ToString("N2");
                }
            }
        }

        private void LoadBookings()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"SELECT b.BookingID, f.FacilityName, b.MemberName, b.PhoneNumber, 
                                 b.BookingDate, b.ParticipantsCount, b.TotalFee, b.BookingStatus
                                 FROM ActivityBookings b
                                 INNER JOIN FacilitySessions s ON b.SessionID = s.SessionID
                                 INNER JOIN SportsFacilities f ON s.FacilityID = f.FacilityID
                                 WHERE 1=1";

                if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                {
                    query += " AND (b.MemberName LIKE @Search OR f.FacilityName LIKE @Search)";
                }
                if (!string.IsNullOrEmpty(ddlFilterStatus.SelectedValue))
                {
                    query += " AND b.BookingStatus = @Status";
                }

                query += " ORDER BY b.BookingID DESC";

                SqlCommand cmd = new SqlCommand(query, conn);
                if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                    cmd.Parameters.AddWithValue("@Search", "%" + txtSearch.Text.Trim() + "%");
                if (!string.IsNullOrEmpty(ddlFilterStatus.SelectedValue))
                    cmd.Parameters.AddWithValue("@Status", ddlFilterStatus.SelectedValue);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvBookings.DataSource = dt;
                gvBookings.DataBind();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlSession.SelectedValue) ||
                string.IsNullOrWhiteSpace(txtMemberName.Text) ||
                string.IsNullOrWhiteSpace(txtBookingDate.Text) ||
                string.IsNullOrWhiteSpace(txtTotalFee.Text))
            {
                ShowMessage("Please fill in all required fields.", false);
                return;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd;
                if (string.IsNullOrEmpty(hfBookingID.Value))
                {
                    // INSERT
                    string query = @"INSERT INTO ActivityBookings 
                                     (SessionID, MemberName, MemberEmail, PhoneNumber, BookingDate, ParticipantsCount, TotalFee, BookingStatus)
                                     VALUES (@SessionID, @MemberName, @MemberEmail, @PhoneNumber, @BookingDate, @Participants, @TotalFee, @Status)";
                    cmd = new SqlCommand(query, conn);
                }
                else
                {
                    // UPDATE
                    string query = @"UPDATE ActivityBookings SET 
                                     SessionID = @SessionID, MemberName = @MemberName, MemberEmail = @MemberEmail,
                                     PhoneNumber = @PhoneNumber, BookingDate = @BookingDate, ParticipantsCount = @Participants,
                                     TotalFee = @TotalFee, BookingStatus = @Status
                                     WHERE BookingID = @BookingID";
                    cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@BookingID", Convert.ToInt32(hfBookingID.Value));
                }

                cmd.Parameters.AddWithValue("@SessionID", Convert.ToInt32(ddlSession.SelectedValue));
                cmd.Parameters.AddWithValue("@MemberName", txtMemberName.Text.Trim());
                cmd.Parameters.AddWithValue("@MemberEmail", txtMemberEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@PhoneNumber", txtPhone.Text.Trim());
                cmd.Parameters.AddWithValue("@BookingDate", Convert.ToDateTime(txtBookingDate.Text));
                cmd.Parameters.AddWithValue("@Participants", Convert.ToInt32(txtParticipants.Text));
                cmd.Parameters.AddWithValue("@TotalFee", Convert.ToDecimal(txtTotalFee.Text));
                cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            ShowMessage(string.IsNullOrEmpty(hfBookingID.Value) ? "Booking added successfully." : "Booking updated successfully.", true);
            ResetForm();
            LoadKPI();
            LoadBookings();
        }

        protected void gvBookings_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int bookingId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditRow")
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("SELECT * FROM ActivityBookings WHERE BookingID = @BookingID", conn);
                    cmd.Parameters.AddWithValue("@BookingID", bookingId);
                    conn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        hfBookingID.Value = dr["BookingID"].ToString();
                        ddlSession.SelectedValue = dr["SessionID"].ToString();
                        txtMemberName.Text = dr["MemberName"].ToString();
                        txtMemberEmail.Text = dr["MemberEmail"].ToString();
                        txtPhone.Text = dr["PhoneNumber"].ToString();
                        txtBookingDate.Text = Convert.ToDateTime(dr["BookingDate"]).ToString("yyyy-MM-dd");
                        txtParticipants.Text = dr["ParticipantsCount"].ToString();
                        txtTotalFee.Text = dr["TotalFee"].ToString();
                        ddlStatus.SelectedValue = dr["BookingStatus"].ToString();

                        lblFormTitle.Text = "Edit Activity Booking (ID: #" + bookingId + ")";
                        btnSave.Text = "UPDATE BOOKING";
                    }
                }
            }
            else if (e.CommandName == "DeleteRow")
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("DELETE FROM ActivityBookings WHERE BookingID = @BookingID", conn);
                    cmd.Parameters.AddWithValue("@BookingID", bookingId);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
                ShowMessage("Booking deleted successfully.", true);
                LoadKPI();
                LoadBookings();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadBookings();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ResetForm();
            pnlMessage.Visible = false;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }

        private void ResetForm()
        {
            hfBookingID.Value = "";
            ddlSession.SelectedIndex = 0;
            txtMemberName.Text = "";
            txtMemberEmail.Text = "";
            txtPhone.Text = "";
            txtBookingDate.Text = "";
            txtParticipants.Text = "1";
            txtTotalFee.Text = "";
            ddlStatus.SelectedIndex = 0;
            lblFormTitle.Text = "Add New Activity Booking";
            btnSave.Text = "SAVE BOOKING";
        }

        private void ShowMessage(string message, bool isSuccess)
        {
            lblMessage.Text = message;
            pnlMessage.CssClass = isSuccess ? "alert-box alert-success" : "alert-box alert-error";
            pnlMessage.Visible = true;
        }
    }
}