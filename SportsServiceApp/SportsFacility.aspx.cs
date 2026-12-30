using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SportsServiceApp
{
    public partial class SportsFacility : Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["SportsDBConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Username"] != null)
                {
                    lblUser.Text = Session["Username"].ToString();
                }
                else
                {
                    lblUser.Text = "Guest";
                }

                LoadFacilityData();
                if (Session["SF_Msg"] != null && Session["SF_MsgType"] != null)
                {
                    ShowMessage(Session["SF_Msg"].ToString(), Session["SF_MsgType"].ToString());
                    Session.Remove("SF_Msg");
                    Session.Remove("SF_MsgType");
                }

            }
        }

        private void LoadFacilityData()
        {
            LoadKpiSummary();
            BindEstimatorDropdown();
            BindFacilities();
        }

        private void LoadKpiSummary()
        {
            string query = @"SELECT COUNT(*) AS TotalCount,
                                    ISNULL(SUM(CASE WHEN Status = 'Active' THEN 1 ELSE 0 END), 0) AS ActiveCount,
                                    ISNULL(AVG(HourlyRate), 0) AS AvgRate
                             FROM SportsFacilities";

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                conn.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        lblTotalFacilities.Text = dr["TotalCount"].ToString();
                        lblActiveFacilities.Text = dr["ActiveCount"].ToString();
                        lblAvgRate.Text = Convert.ToDecimal(dr["AvgRate"]).ToString("N2");
                    }
                }
            }
        }

        private void BindEstimatorDropdown()
        {
            string currentVal = ddlEstFacility.SelectedValue;
            string query = "SELECT FacilityID, FacilityName + ' (' + Status + ')' AS DisplayText FROM SportsFacilities ORDER BY FacilityName ASC";

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlDataAdapter da = new SqlDataAdapter(query, conn))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlEstFacility.DataSource = dt;
                ddlEstFacility.DataTextField = "DisplayText";
                ddlEstFacility.DataValueField = "FacilityID";
                ddlEstFacility.DataBind();
                ddlEstFacility.Items.Insert(0, new ListItem("-- Select Facility --", ""));

                if (!string.IsNullOrEmpty(currentVal) && ddlEstFacility.Items.FindByValue(currentVal) != null)
                {
                    ddlEstFacility.SelectedValue = currentVal;
                }
            }
        }

        private void BindFacilities()
        {
            string search = txtSearch.Text.Trim();
            string filterType = ddlFilterType.SelectedValue;
            string filterStatus = ddlFilterStatus.SelectedValue;

            string query = @"SELECT FacilityID, FacilityName, FacilityType, LocationZone, MaxCapacity, HourlyRate, Status,
                                    CASE WHEN Status = 'Active' THEN HourlyRate * 8 ELSE 0 END AS DailyEst8Hr
                             FROM SportsFacilities
                             WHERE 1 = 1";

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand())
            {
                if (!string.IsNullOrWhiteSpace(search))
                {
                    query += " AND (FacilityName LIKE @Search OR LocationZone LIKE @Search)";
                    cmd.Parameters.AddWithValue("@Search", "%" + search + "%");
                }
                if (filterType != "ALL")
                {
                    query += " AND FacilityType = @FacilityType";
                    cmd.Parameters.AddWithValue("@FacilityType", filterType);
                }
                if (filterStatus != "ALL")
                {
                    query += " AND Status = @Status";
                    cmd.Parameters.AddWithValue("@Status", filterStatus);
                }

                query += " ORDER BY FacilityID ASC";
                cmd.CommandText = query;
                cmd.Connection = conn;

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvFacilities.DataSource = dt;
                    gvFacilities.DataBind();
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string name = txtFacilityName.Text.Trim();
            string type = ddlFacilityType.SelectedValue;
            string zone = txtLocationZone.Text.Trim();
            string status = ddlStatus.SelectedValue;

            if (name.Length < 3 || string.IsNullOrEmpty(type) || zone.Length < 3)
            {
                ShowMessage("Please complete facility name, type, and location zone properly.", "danger");
                return;
            }

            int maxCapacity;
            if (!int.TryParse(txtMaxCapacity.Text.Trim(), out maxCapacity) || maxCapacity < 1 || maxCapacity > 500)
            {
                ShowMessage("Max capacity must be a whole number between 1 and 500.", "danger");
                return;
            }

            decimal hourlyRate;
            string rawRate = txtHourlyRate.Text.Trim();
            bool parsedRate = decimal.TryParse(rawRate, NumberStyles.Number, CultureInfo.InvariantCulture, out hourlyRate)
                || decimal.TryParse(rawRate, out hourlyRate);

            if (!parsedRate || hourlyRate < 1m || hourlyRate > 10000m)
            {
                ShowMessage("Hourly rate must be between RM 1.00 and RM 10,000.00.", "danger");
                return;
            }

            if (status != "Active" && status != "Maintenance" && status != "Closed")
            {
                ShowMessage("Invalid status selected.", "danger");
                return;
            }

            bool isUpdate = !string.IsNullOrEmpty(hfFacilityID.Value);
            int facilityId = 0;

            if (isUpdate && !int.TryParse(hfFacilityID.Value, out facilityId))
            {
                ShowMessage("Invalid facility record selected.", "danger");
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    string dupSql = isUpdate
                        ? "SELECT COUNT(*) FROM SportsFacilities WHERE LOWER(FacilityName) = LOWER(@FacilityName) AND FacilityID <> @FacilityID"
                        : "SELECT COUNT(*) FROM SportsFacilities WHERE LOWER(FacilityName) = LOWER(@FacilityName)";

                    using (SqlCommand dupCmd = new SqlCommand(dupSql, conn))
                    {
                        dupCmd.Parameters.AddWithValue("@FacilityName", name);
                        if (isUpdate)
                        {
                            dupCmd.Parameters.AddWithValue("@FacilityID", facilityId);
                        }

                        int existing = Convert.ToInt32(dupCmd.ExecuteScalar());
                        if (existing > 0)
                        {
                            ShowMessage("A facility with this name already exists. Use a different name.", "warning");
                            return;
                        }
                    }

                    string sql;
                    if (isUpdate)
                    {
                        sql = @"UPDATE SportsFacilities
                                SET FacilityName = @FacilityName,
                                    FacilityType = @FacilityType,
                                    LocationZone = @LocationZone,
                                    MaxCapacity = @MaxCapacity,
                                    HourlyRate = @HourlyRate,
                                    Status = @Status
                                WHERE FacilityID = @FacilityID";
                    }
                    else
                    {
                        sql = @"INSERT INTO SportsFacilities (FacilityName, FacilityType, LocationZone, MaxCapacity, HourlyRate, Status)
                                VALUES (@FacilityName, @FacilityType, @LocationZone, @MaxCapacity, @HourlyRate, @Status)";
                    }

                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    {
                        cmd.Parameters.AddWithValue("@FacilityName", name);
                        cmd.Parameters.AddWithValue("@FacilityType", type);
                        cmd.Parameters.AddWithValue("@LocationZone", zone);
                        cmd.Parameters.AddWithValue("@MaxCapacity", maxCapacity);
                        cmd.Parameters.AddWithValue("@HourlyRate", Math.Round(hourlyRate, 2));
                        cmd.Parameters.AddWithValue("@Status", status);
                        if (isUpdate)
                        {
                            cmd.Parameters.AddWithValue("@FacilityID", facilityId);
                        }

                        cmd.ExecuteNonQuery();
                    }
                }

                Session["SF_Msg"] = isUpdate ? "Facility details updated successfully." : "New sports facility added successfully.";
                Session["SF_MsgType"] = "success";
                Response.Redirect(Request.Url.AbsolutePath, false);
                Context.ApplicationInstance.CompleteRequest();
                return;

            }
            catch (SqlException)
            {
                ShowMessage("Database error occurred while saving the facility. Please try again.", "danger");
            }
        }

        protected void gvFacilities_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int facilityId;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out facilityId))
            {
                return;
            }

            if (e.CommandName == "EditFacility")
            {
                LoadFacilityIntoForm(facilityId);
            }
            else if (e.CommandName == "DeleteFacility")
            {
                DeleteFacility(facilityId);
            }
        }

        private void LoadFacilityIntoForm(int facilityId)
        {
            string sql = @"SELECT FacilityID, FacilityName, FacilityType, LocationZone, MaxCapacity, HourlyRate, Status
                           FROM SportsFacilities
                           WHERE FacilityID = @FacilityID";

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                cmd.Parameters.AddWithValue("@FacilityID", facilityId);
                conn.Open();

                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        hfFacilityID.Value = dr["FacilityID"].ToString();
                        txtFacilityName.Text = dr["FacilityName"].ToString();
                        txtLocationZone.Text = dr["LocationZone"].ToString();
                        txtMaxCapacity.Text = dr["MaxCapacity"].ToString();
                        txtHourlyRate.Text = Convert.ToDecimal(dr["HourlyRate"]).ToString("0.00", CultureInfo.InvariantCulture);

                        string fType = dr["FacilityType"].ToString();
                        if (ddlFacilityType.Items.FindByValue(fType) != null)
                        {
                            ddlFacilityType.SelectedValue = fType;
                        }

                        string fStatus = dr["Status"].ToString();
                        if (ddlStatus.Items.FindByValue(fStatus) != null)
                        {
                            ddlStatus.SelectedValue = fStatus;
                        }

                        lblFormTitle.Text = "Update Sports Facility (ID: " + facilityId + ")";
                        btnSave.Text = "Update Facility";
                        lblMessage.Visible = false;
                    }
                    else
                    {
                        ShowMessage("Selected facility was not found.", "warning");
                    }
                }
            }
        }

        private void DeleteFacility(int facilityId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    using (SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM FacilitySessions WHERE FacilityID = @FacilityID", conn))
                    {
                        checkCmd.Parameters.AddWithValue("@FacilityID", facilityId);
                        int linkedSessions = Convert.ToInt32(checkCmd.ExecuteScalar());

                        if (linkedSessions > 0)
                        {
                            ShowMessage("Cannot delete this facility because it is linked to " + linkedSessions + " scheduled session(s). Change status to Maintenance or Closed instead.", "warning");
                            return;
                        }
                    }

                    using (SqlCommand delCmd = new SqlCommand("DELETE FROM SportsFacilities WHERE FacilityID = @FacilityID", conn))
                    {
                        delCmd.Parameters.AddWithValue("@FacilityID", facilityId);
                        delCmd.ExecuteNonQuery();
                    }
                }

                Session["SF_Msg"] = "Sports facility deleted successfully.";
                Session["SF_MsgType"] = "success";
                Response.Redirect(Request.Url.AbsolutePath, false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }
            catch (SqlException ex)
            {
                if (ex.Number == 547)
                {
                    ShowMessage("Cannot delete this facility because related records still exist in the database.", "warning");
                }
                else
                {
                    ShowMessage("Database error occurred while deleting the facility.", "danger");
                }
            }
        }

        protected void btnCalculate_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            int facilityId;
            int hours;
            if (!int.TryParse(ddlEstFacility.SelectedValue, out facilityId))
            {
                ShowMessage("Please select a valid facility for rate estimation.", "warning");
                return;
            }
            if (!int.TryParse(txtEstHours.Text.Trim(), out hours) || hours < 1 || hours > 24)
            {
                ShowMessage("Booking duration must be between 1 and 24 hours.", "warning");
                return;
            }

            string facilityName = "";
            string status = "";
            decimal hourlyRate = 0m;

            string sql = "SELECT FacilityName, HourlyRate, Status FROM SportsFacilities WHERE FacilityID = @FacilityID";
            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                cmd.Parameters.AddWithValue("@FacilityID", facilityId);
                conn.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (!dr.Read())
                    {
                        ShowMessage("Facility record not found.", "warning");
                        return;
                    }
                    facilityName = dr["FacilityName"].ToString();
                    hourlyRate = Convert.ToDecimal(dr["HourlyRate"]);
                    status = dr["Status"].ToString();
                }
            }

            string category = ddlEstCategory.SelectedValue;
            pnlEstimateResult.Visible = true;

            if (status != "Active")
            {
                lblEstSummary.Text = facilityName + " &bull; Status: " + status + " (RM " + hourlyRate.ToString("N2") + " / hr)";
                lblEstBase.Text = "RM 0.00";
                lblEstCategoryAdj.Text = "RM 0.00";
                lblEstPeak.Text = "RM 0.00";
                lblEstBulk.Text = "RM 0.00";
                lblEstTotal.Text = "RM 0.00";
                lblEstNote.Text = "Facility is currently " + status + " and unavailable for booking. Charge is set to RM 0.00.";
                return;
            }

            decimal baseCharge = Math.Round(hourlyRate * hours, 2);
            decimal categoryAdj = 0m;
            string categoryNote = "Standard (0%)";

            if (category == "Member")
            {
                categoryAdj = -Math.Round(baseCharge * 0.15m, 2);
                categoryNote = "Student / Member (-15%)";
            }
            else if (category == "Tournament")
            {
                categoryAdj = Math.Round(baseCharge * 0.20m, 2);
                categoryNote = "Tournament (+20%)";
            }

            decimal peakSurcharge = chkPeakHour.Checked ? Math.Round(baseCharge * 0.10m, 2) : 0m;
            decimal bulkDiscount = hours >= 4 ? -Math.Round(baseCharge * 0.05m, 2) : 0m;
            decimal total = baseCharge + categoryAdj + peakSurcharge + bulkDiscount;
            if (total < 0m)
            {
                total = 0m;
            }

            lblEstSummary.Text = facilityName + " &bull; " + hours + " hour(s) &times; RM " + hourlyRate.ToString("N2") + " &bull; " + categoryNote;
            lblEstBase.Text = "RM " + baseCharge.ToString("N2");
            lblEstCategoryAdj.Text = FormatSignedAmount(categoryAdj);
            lblEstPeak.Text = FormatSignedAmount(peakSurcharge);
            lblEstBulk.Text = FormatSignedAmount(bulkDiscount);
            lblEstTotal.Text = "RM " + total.ToString("N2");
            lblEstNote.Text = "Calculated from live Hourly Rate in database. Adjust hours or category above to recalculate.";
        }

        private string FormatSignedAmount(decimal amount)
        {
            if (amount > 0m)
            {
                return "+ RM " + amount.ToString("N2");
            }
            if (amount < 0m)
            {
                return "- RM " + Math.Abs(amount).ToString("N2");
            }
            return "RM 0.00";
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindFacilities();
        }

        protected void btnResetFilter_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlFilterType.SelectedValue = "ALL";
            ddlFilterStatus.SelectedValue = "ALL";
            BindFacilities();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ResetForm();
            lblMessage.Visible = false;
        }

        private void ResetForm()
        {
            hfFacilityID.Value = "";
            txtFacilityName.Text = "";
            ddlFacilityType.SelectedIndex = 0;
            txtLocationZone.Text = "";
            txtMaxCapacity.Text = "";
            txtHourlyRate.Text = "";
            ddlStatus.SelectedValue = "Active";
            lblFormTitle.Text = "Add New Sports Facility";
            btnSave.Text = "Save Facility";
        }

        private void ShowMessage(string text, string type)
        {
            lblMessage.Text = text;
            lblMessage.CssClass = "alert alert-" + type + " d-block rounded-0";
            lblMessage.Visible = true;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
