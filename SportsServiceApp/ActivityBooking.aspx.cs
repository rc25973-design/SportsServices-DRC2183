using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SportsServiceApp
{
    public partial class ActivityBooking : System.Web.UI.Page
    {
        private string ConnStr
        {
            get
            {
                var setting = ConfigurationManager.ConnectionStrings["SportsDBConn"];
                if (setting == null || string.IsNullOrWhiteSpace(setting.ConnectionString))
                    throw new InvalidOperationException("Missing connection string 'SportsDBConn' in Web.config.");
                return setting.ConnectionString;
            }
        }

        // This page has its own layout, so it needs the same login check as Site.Master.
        protected void Page_Init(object sender, EventArgs e)
        {
            if (Session["Username"] == null)
            {
                Response.Redirect("~/Login");
                return;
            }
            lblStaffName.Text = Server.HtmlEncode(Session["Username"].ToString().ToUpper());
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSessions();
                LoadKPI();
                LoadBookings();
            }
        }

        private void LoadSessions()
        {
            using (SqlConnection conn = new SqlConnection(ConnStr))
            {
                string query = @"SELECT s.SessionID,
                                 f.FacilityName + ' - ' + CONVERT(VARCHAR(11), s.SessionDate, 106)
                                 + ' ' + CONVERT(VARCHAR(5), s.StartTime, 108) + ' (' + s.Status + ')' AS DisplayText
                                 FROM dbo.FacilitySessions s
                                 INNER JOIN dbo.SportsFacilities f ON f.FacilityID = s.FacilityID
                                 ORDER BY s.SessionDate, s.StartTime";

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
            using (SqlConnection conn = new SqlConnection(ConnStr))
            {
                string query = @"SELECT
                                 COUNT(*) AS TotalBookings,
                                 ISNULL(SUM(ParticipantsCount), 0) AS TotalParticipants,
                                 ISNULL(SUM(CASE WHEN BookingStatus = 'Confirmed' THEN TotalFee ELSE 0 END), 0) AS TotalRevenue
                                 FROM dbo.ActivityBookings";

                SqlCommand cmd = new SqlCommand(query, conn);
                conn.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        lblTotalBookings.Text = dr["TotalBookings"].ToString();
                        lblTotalParticipants.Text = dr["TotalParticipants"].ToString();
                        lblTotalRevenue.Text = "RM " + Convert.ToDecimal(dr["TotalRevenue"]).ToString("N2");
                    }
                }
            }
        }

        private void LoadBookings()
        {
            using (SqlConnection conn = new SqlConnection(ConnStr))
            {
                string query = @"SELECT b.BookingID,
                                 ISNULL(f.FacilityName, 'Session #' + CAST(b.SessionID AS VARCHAR(10))) AS FacilityName,
                                 b.MemberName,
                                 b.PhoneNumber,
                                 b.BookingDate,
                                 b.ParticipantsCount,
                                 b.TotalFee,
                                 b.BookingStatus
                                 FROM dbo.ActivityBookings b
                                 LEFT JOIN dbo.FacilitySessions s ON s.SessionID = b.SessionID
                                 LEFT JOIN dbo.SportsFacilities f ON f.FacilityID = s.FacilityID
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

            DateTime bookingDate;
            int participants;
            decimal totalFee;
            if (!DateTime.TryParse(txtBookingDate.Text, out bookingDate))
            {
                ShowMessage("Please enter a valid booking date.", false);
                return;
            }
            if (!int.TryParse(txtParticipants.Text, out participants) || participants < 1)
            {
                ShowMessage("Participants must be a whole number, 1 or more.", false);
                return;
            }
            // 99999999.99 is the largest value the TotalFee column can hold.
            if (!decimal.TryParse(txtTotalFee.Text, out totalFee) || totalFee < 0 || totalFee > 99999999.99m)
            {
                ShowMessage("Total fee must be a number, for example 50.00.", false);
                return;
            }

            using (SqlConnection conn = new SqlConnection(ConnStr))
            {
                SqlCommand cmd;
                if (string.IsNullOrEmpty(hfBookingID.Value))
                {
                    string query = @"INSERT INTO dbo.ActivityBookings
                                     (SessionID, MemberName, MemberEmail, PhoneNumber, BookingDate, ParticipantsCount, TotalFee, BookingStatus)
                                     VALUES (@SessionID, @MemberName, @MemberEmail, @PhoneNumber, @BookingDate, @Participants, @TotalFee, @Status)";
                    cmd = new SqlCommand(query, conn);
                }
                else
                {
                    string query = @"UPDATE dbo.ActivityBookings SET
                                     SessionID = @SessionID,
                                     MemberName = @MemberName,
                                     MemberEmail = @MemberEmail,
                                     PhoneNumber = @PhoneNumber,
                                     BookingDate = @BookingDate,
                                     ParticipantsCount = @Participants,
                                     TotalFee = @TotalFee,
                                     BookingStatus = @Status
                                     WHERE BookingID = @BookingID";
                    cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@BookingID", Convert.ToInt32(hfBookingID.Value));
                }

                cmd.Parameters.AddWithValue("@SessionID", Convert.ToInt32(ddlSession.SelectedValue));
                cmd.Parameters.AddWithValue("@MemberName", txtMemberName.Text.Trim());
                cmd.Parameters.AddWithValue("@MemberEmail", txtMemberEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@PhoneNumber", txtPhone.Text.Trim());
                cmd.Parameters.AddWithValue("@BookingDate", bookingDate);
                cmd.Parameters.AddWithValue("@Participants", participants);
                cmd.Parameters.AddWithValue("@TotalFee", totalFee);
                cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            ShowMessage(string.IsNullOrEmpty(hfBookingID.Value) ? "Booking added successfully." : "Booking updated successfully.", true);
            ResetForm();
            LoadSessions();
            LoadKPI();
            LoadBookings();
        }

        protected void gvBookings_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int bookingId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditRow")
            {
                using (SqlConnection conn = new SqlConnection(ConnStr))
                {
                    SqlCommand cmd = new SqlCommand("SELECT * FROM dbo.ActivityBookings WHERE BookingID = @BookingID", conn);
                    cmd.Parameters.AddWithValue("@BookingID", bookingId);
                    conn.Open();
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            hfBookingID.Value = dr["BookingID"].ToString();
                            string sessionVal = dr["SessionID"].ToString();
                            if (ddlSession.Items.FindByValue(sessionVal) == null)
                            {
                                ddlSession.Items.Add(new ListItem("Session #" + sessionVal, sessionVal));
                            }
                            ddlSession.SelectedValue = sessionVal;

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
            }
            else if (e.CommandName == "DeleteRow")
            {
                using (SqlConnection conn = new SqlConnection(ConnStr))
                {
                    SqlCommand cmd = new SqlCommand("DELETE FROM dbo.ActivityBookings WHERE BookingID = @BookingID", conn);
                    cmd.Parameters.AddWithValue("@BookingID", bookingId);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                ShowMessage("Booking deleted successfully.", true);
                LoadSessions();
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