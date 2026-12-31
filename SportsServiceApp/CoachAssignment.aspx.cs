using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SportsServiceApp
{
    public partial class CoachAssignment : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["SportsDBConn"].ConnectionString;

        protected void Page_Init(object sender, EventArgs e)
        {
            if (Session["Username"] == null)
            {
                Response.Redirect("~/Login");
                return;
            }
            lblStaff.Text = Server.HtmlEncode(Session["Username"].ToString());
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    LoadCoaches();
                    LoadAssignments();
                }
                catch (Exception ex)
                {
                    ShowDatabaseError(ex);
                }
            }
        }

        private void LoadCoaches()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT CoachID, FullName + ' (' + Specialty + ')' AS CoachLabel FROM Coaches WHERE Status = 'Active' ORDER BY FullName";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                ddlCoach.DataSource = cmd.ExecuteReader();
                ddlCoach.DataTextField = "CoachLabel";
                ddlCoach.DataValueField = "CoachID";
                ddlCoach.DataBind();
            }
            ddlCoach.Items.Insert(0, new ListItem("-- Select Coach --", ""));
        }

        private void LoadAssignments()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT a.AssignmentID, c.FullName, c.Specialty, a.ServiceName, a.AssignedDate,
                           a.TimeSlot, a.Location, a.Status, a.Remarks
                    FROM CoachAssignments a
                    INNER JOIN Coaches c ON a.CoachID = c.CoachID
                    ORDER BY a.AssignedDate DESC, a.TimeSlot ASC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvAssignments.DataSource = dt;
                gvAssignments.DataBind();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            DateTime assignedDate;
            if (!DateTime.TryParse(txtDate.Text, out assignedDate))
            {
                ShowMessage("Error: Please enter a valid date.", false);
                return;
            }

            bool isNew = string.IsNullOrEmpty(hfAssignmentID.Value);
            int assignmentId = isNew ? 0 : int.Parse(hfAssignmentID.Value);
            int coachId = int.Parse(ddlCoach.SelectedValue);

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    // Block double-booking: same coach and date, overlapping time (ignoring cancelled and the row being edited).
                    // Slots are "HH:mm - HH:mm", so comparing the start and end text compares the times.
                    string clashQuery = @"SELECT COUNT(*) FROM CoachAssignments
                        WHERE CoachID = @CoachID AND AssignedDate = @Date
                          AND LEFT(TimeSlot, 5) < @SlotEnd AND RIGHT(TimeSlot, 5) > @SlotStart
                          AND Status <> 'Cancelled' AND AssignmentID <> @ID";
                    SqlCommand clashCmd = new SqlCommand(clashQuery, con);
                    clashCmd.Parameters.AddWithValue("@CoachID", coachId);
                    clashCmd.Parameters.AddWithValue("@Date", assignedDate);
                    clashCmd.Parameters.AddWithValue("@SlotStart", ddlTimeSlot.SelectedValue.Substring(0, 5));
                    clashCmd.Parameters.AddWithValue("@SlotEnd", ddlTimeSlot.SelectedValue.Substring(ddlTimeSlot.SelectedValue.Length - 5));
                    clashCmd.Parameters.AddWithValue("@ID", assignmentId);
                    if (ddlStatus.SelectedValue != "Cancelled" && (int)clashCmd.ExecuteScalar() > 0)
                    {
                        ShowMessage("Error: This coach already has an assignment that overlaps this time. Choose another time slot or coach.", false);
                        return;
                    }

                    SqlCommand cmd;
                    if (isNew)
                    {
                        cmd = new SqlCommand(@"INSERT INTO CoachAssignments
                            (CoachID, ServiceName, AssignedDate, TimeSlot, Location, Status, Remarks)
                            VALUES (@CoachID, @ServiceName, @Date, @TimeSlot, @Location, @Status, @Remarks)", con);
                    }
                    else
                    {
                        cmd = new SqlCommand(@"UPDATE CoachAssignments
                            SET CoachID = @CoachID, ServiceName = @ServiceName, AssignedDate = @Date,
                                TimeSlot = @TimeSlot, Location = @Location, Status = @Status, Remarks = @Remarks
                            WHERE AssignmentID = @ID", con);
                        cmd.Parameters.AddWithValue("@ID", assignmentId);
                    }

                    string remarks = txtRemarks.Text.Trim();
                    cmd.Parameters.AddWithValue("@CoachID", coachId);
                    cmd.Parameters.AddWithValue("@ServiceName", txtServiceName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Date", assignedDate);
                    cmd.Parameters.AddWithValue("@TimeSlot", ddlTimeSlot.SelectedValue);
                    cmd.Parameters.AddWithValue("@Location", txtLocation.Text.Trim());
                    cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                    cmd.Parameters.AddWithValue("@Remarks", remarks.Length == 0 ? (object)DBNull.Value : remarks);
                    cmd.ExecuteNonQuery();
                }

                ShowMessage("Success: Coach assignment " + (isNew ? "created" : "updated") + " successfully.", true);
                ClearForm();
                LoadAssignments();
            }
            catch (Exception ex)
            {
                ShowDatabaseError(ex);
            }
        }

        protected void gvAssignments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName != "EditAssignment" && e.CommandName != "DeleteAssignment") return;
            int assignmentId = Convert.ToInt32(e.CommandArgument);

            try
            {
                if (e.CommandName == "EditAssignment")
                {
                    using (SqlConnection con = new SqlConnection(connStr))
                    {
                        SqlCommand cmd = new SqlCommand("SELECT * FROM CoachAssignments WHERE AssignmentID = @ID", con);
                        cmd.Parameters.AddWithValue("@ID", assignmentId);
                        con.Open();
                        using (SqlDataReader dr = cmd.ExecuteReader())
                        {
                            if (!dr.Read())
                            {
                                ShowMessage("Error: Assignment not found.", false);
                                return;
                            }

                            hfAssignmentID.Value = dr["AssignmentID"].ToString();
                            string coachId = dr["CoachID"].ToString();
                            // Coach may be inactive now and missing from the dropdown
                            if (ddlCoach.Items.FindByValue(coachId) == null)
                                ddlCoach.Items.Add(new ListItem("Coach #" + coachId + " (inactive)", coachId));
                            ddlCoach.SelectedValue = coachId;
                            txtServiceName.Text = dr["ServiceName"].ToString();
                            txtDate.Text = Convert.ToDateTime(dr["AssignedDate"]).ToString("yyyy-MM-dd");
                            string slot = dr["TimeSlot"].ToString();
                            if (ddlTimeSlot.Items.FindByValue(slot) == null)
                                ddlTimeSlot.Items.Add(new ListItem(slot));
                            ddlTimeSlot.SelectedValue = slot;
                            txtLocation.Text = dr["Location"].ToString();
                            ddlStatus.SelectedValue = dr["Status"].ToString();
                            txtRemarks.Text = dr["Remarks"].ToString();
                        }
                    }

                    lblFormTitle.Text = "Update Assignment (ID: " + assignmentId + ")";
                    btnSave.Text = "Update";
                    lblMessage.Visible = false;
                }
                else
                {
                    using (SqlConnection con = new SqlConnection(connStr))
                    {
                        SqlCommand cmd = new SqlCommand("DELETE FROM CoachAssignments WHERE AssignmentID = @ID", con);
                        cmd.Parameters.AddWithValue("@ID", assignmentId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }

                    if (hfAssignmentID.Value == assignmentId.ToString()) ClearForm();
                    ShowMessage("Success: Coach assignment deleted.", true);
                    LoadAssignments();
                }
            }
            catch (Exception ex)
            {
                ShowDatabaseError(ex);
            }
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
            hfAssignmentID.Value = "";
            ddlCoach.SelectedIndex = 0;
            txtServiceName.Text = "";
            txtDate.Text = "";
            ddlTimeSlot.SelectedIndex = 0;
            txtLocation.Text = "";
            ddlStatus.SelectedIndex = 0;
            txtRemarks.Text = "";
            lblFormTitle.Text = "New Assignment";
            btnSave.Text = "Assign Coach";
        }

        private void ShowDatabaseError(Exception ex)
        {
            // Full details go to the Visual Studio Output window, not to the user
            System.Diagnostics.Trace.TraceError(ex.ToString());
            ShowMessage("Database Error: The request could not be completed. Please try again.", false);
        }

        private void ShowMessage(string message, bool isSuccess)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = isSuccess ? "alert alert-success d-block rounded-0" : "alert alert-danger d-block rounded-0";
            lblMessage.Visible = true;
        }
    }
}
