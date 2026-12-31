using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SportsServiceApp
{
    public partial class SportsFacility : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SportsDBConn"].ConnectionString;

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

                LoadAll();

                if (Session["msg"] != null && Session["msgType"] != null)
                {
                    ShowMsg(Session["msg"].ToString(), Session["msgType"].ToString());
                    Session.Remove("msg");
                    Session.Remove("msgType");
                }
            }
        }

        void LoadAll()
        {
            LoadSummary();
            LoadDropdown();
            LoadTable();
        }

        void LoadSummary()
        {
            string sql = @"SELECT COUNT(*) AS Total,
                                  ISNULL(SUM(CASE WHEN Status = 'Active' THEN 1 ELSE 0 END), 0) AS Active,
                                  ISNULL(AVG(HourlyRate), 0) AS AvgRate
                           FROM SportsFacilities";

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand(sql, conn);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    lblTotal.Text = dr["Total"].ToString();
                    lblActive.Text = dr["Active"].ToString();
                    lblAvg.Text = Convert.ToDecimal(dr["AvgRate"]).ToString("N2");
                }
            }
        }

        void LoadDropdown()
        {
            string oldVal = ddlCalcFacility.SelectedValue;
            string sql = "SELECT FacilityID, FacilityName + ' (' + Status + ')' AS TextName FROM SportsFacilities ORDER BY FacilityName";

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlCalcFacility.DataSource = dt;
                ddlCalcFacility.DataTextField = "TextName";
                ddlCalcFacility.DataValueField = "FacilityID";
                ddlCalcFacility.DataBind();
                ddlCalcFacility.Items.Insert(0, new ListItem("-- Select Facility --", ""));

                if (oldVal != "" && ddlCalcFacility.Items.FindByValue(oldVal) != null)
                {
                    ddlCalcFacility.SelectedValue = oldVal;
                }
            }
        }

        void LoadTable()
        {
            string search = txtSearch.Text.Trim();
            string type = ddlFilterType.SelectedValue;
            string status = ddlFilterStatus.SelectedValue;

            string sql = @"SELECT FacilityID, FacilityName, FacilityType, LocationZone, MaxCapacity, HourlyRate, Status,
                                  CASE WHEN Status = 'Active' THEN HourlyRate * 8 ELSE 0 END AS Est8Hr
                           FROM SportsFacilities
                           WHERE 1 = 1";

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand();
                cmd.Connection = conn;

                if (search != "")
                {
                    sql += " AND (FacilityName LIKE @search OR LocationZone LIKE @search)";
                    cmd.Parameters.AddWithValue("@search", "%" + search + "%");
                }
                if (type != "ALL")
                {
                    sql += " AND FacilityType = @type";
                    cmd.Parameters.AddWithValue("@type", type);
                }
                if (status != "ALL")
                {
                    sql += " AND Status = @status";
                    cmd.Parameters.AddWithValue("@status", status);
                }

                sql += " ORDER BY FacilityID";
                cmd.CommandText = sql;

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvFacilities.DataSource = dt;
                gvFacilities.DataBind();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string name = txtName.Text.Trim();
            string type = ddlType.SelectedValue;
            string zone = txtZone.Text.Trim();
            string status = ddlStatus.SelectedValue;

            if (name.Length < 3 || type == "" || zone.Length < 3)
            {
                ShowMsg("Please fill in facility name, type, and location zone properly.", "danger");
                return;
            }

            int cap;
            if (!int.TryParse(txtCap.Text.Trim(), out cap) || cap < 1 || cap > 500)
            {
                ShowMsg("Max capacity must be between 1 and 500.", "danger");
                return;
            }

            decimal rate;
            if (!decimal.TryParse(txtRate.Text.Trim(), out rate) || rate < 1 || rate > 10000)
            {
                ShowMsg("Hourly rate must be between RM 1 and RM 10,000.", "danger");
                return;
            }

            if (status != "Active" && status != "Maintenance" && status != "Closed")
            {
                ShowMsg("Invalid status selected.", "danger");
                return;
            }

            bool isEdit = hfId.Value != "";
            int id = 0;
            if (isEdit && !int.TryParse(hfId.Value, out id))
            {
                ShowMsg("Invalid facility selected.", "danger");
                return;
            }

            bool saved = false;
            string textMsg = "";

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    string checkSql;
                    if (isEdit)
                    {
                        checkSql = "SELECT COUNT(*) FROM SportsFacilities WHERE LOWER(FacilityName) = LOWER(@name) AND FacilityID <> @id";
                    }
                    else
                    {
                        checkSql = "SELECT COUNT(*) FROM SportsFacilities WHERE LOWER(FacilityName) = LOWER(@name)";
                    }

                    SqlCommand checkCmd = new SqlCommand(checkSql, conn);
                    checkCmd.Parameters.AddWithValue("@name", name);
                    if (isEdit)
                    {
                        checkCmd.Parameters.AddWithValue("@id", id);
                    }

                    int dup = Convert.ToInt32(checkCmd.ExecuteScalar());
                    if (dup > 0)
                    {
                        ShowMsg("Facility name already exists. Please use another name.", "warning");
                        return;
                    }

                    string sql;
                    if (isEdit)
                    {
                        sql = @"UPDATE SportsFacilities
                                SET FacilityName = @name,
                                    FacilityType = @type,
                                    LocationZone = @zone,
                                    MaxCapacity = @cap,
                                    HourlyRate = @rate,
                                    Status = @status
                                WHERE FacilityID = @id";
                        textMsg = "Facility updated successfully.";
                    }
                    else
                    {
                        sql = @"INSERT INTO SportsFacilities (FacilityName, FacilityType, LocationZone, MaxCapacity, HourlyRate, Status)
                                VALUES (@name, @type, @zone, @cap, @rate, @status)";
                        textMsg = "New facility added successfully.";
                    }

                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@name", name);
                    cmd.Parameters.AddWithValue("@type", type);
                    cmd.Parameters.AddWithValue("@zone", zone);
                    cmd.Parameters.AddWithValue("@cap", cap);
                    cmd.Parameters.AddWithValue("@rate", Math.Round(rate, 2));
                    cmd.Parameters.AddWithValue("@status", status);
                    if (isEdit)
                    {
                        cmd.Parameters.AddWithValue("@id", id);
                    }

                    cmd.ExecuteNonQuery();
                    saved = true;
                }
            }
            catch (SqlException)
            {
                ShowMsg("Database error while saving facility.", "danger");
            }

            if (saved)
            {
                Session["msg"] = textMsg;
                Session["msgType"] = "success";
                Response.Redirect("SportsFacility.aspx");
            }
        }

        protected void gvFacilities_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id;
            if (!int.TryParse(e.CommandArgument.ToString(), out id))
            {
                return;
            }

            if (e.CommandName == "EditRow")
            {
                LoadRow(id);
            }
            else if (e.CommandName == "DeleteRow")
            {
                DeleteRow(id);
            }
        }

        void LoadRow(int id)
        {
            string sql = "SELECT * FROM SportsFacilities WHERE FacilityID = @id";

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@id", id);
                conn.Open();

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    hfId.Value = dr["FacilityID"].ToString();
                    txtName.Text = dr["FacilityName"].ToString();
                    txtZone.Text = dr["LocationZone"].ToString();
                    txtCap.Text = dr["MaxCapacity"].ToString();
                    txtRate.Text = Convert.ToDecimal(dr["HourlyRate"]).ToString("0.00");

                    string type = dr["FacilityType"].ToString();
                    if (ddlType.Items.FindByValue(type) != null)
                    {
                        ddlType.SelectedValue = type;
                    }

                    string status = dr["Status"].ToString();
                    if (ddlStatus.Items.FindByValue(status) != null)
                    {
                        ddlStatus.SelectedValue = status;
                    }

                    lblFormTitle.Text = "Edit Sports Facility (ID: " + id + ")";
                    btnSave.Text = "Update Facility";
                    lblMsg.Visible = false;
                }
                else
                {
                    ShowMsg("Facility not found.", "warning");
                }
            }
        }

        void DeleteRow(int id)
        {
            bool deleted = false;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM FacilitySessions WHERE FacilityID = @id", conn);
                    checkCmd.Parameters.AddWithValue("@id", id);
                    int used = Convert.ToInt32(checkCmd.ExecuteScalar());

                    if (used > 0)
                    {
                        ShowMsg("Cannot delete this facility because it has " + used + " session(s). Set status to Maintenance or Closed instead.", "warning");
                        return;
                    }

                    SqlCommand delCmd = new SqlCommand("DELETE FROM SportsFacilities WHERE FacilityID = @id", conn);
                    delCmd.Parameters.AddWithValue("@id", id);
                    delCmd.ExecuteNonQuery();
                    deleted = true;
                }
            }
            catch (SqlException ex)
            {
                if (ex.Number == 547)
                {
                    ShowMsg("Cannot delete this facility because it is used by other records.", "warning");
                }
                else
                {
                    ShowMsg("Database error while deleting facility.", "danger");
                }
            }

            if (deleted)
            {
                Session["msg"] = "Facility deleted successfully.";
                Session["msgType"] = "success";
                Response.Redirect("SportsFacility.aspx");
            }
        }

        protected void btnCalc_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            int id;
            int hrs;
            if (!int.TryParse(ddlCalcFacility.SelectedValue, out id))
            {
                ShowMsg("Please select a facility.", "warning");
                return;
            }
            if (!int.TryParse(txtHours.Text.Trim(), out hrs) || hrs < 1 || hrs > 24)
            {
                ShowMsg("Hours must be between 1 and 24.", "warning");
                return;
            }

            string name = "";
            string status = "";
            decimal rate = 0;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT FacilityName, HourlyRate, Status FROM SportsFacilities WHERE FacilityID = @id", conn);
                cmd.Parameters.AddWithValue("@id", id);
                conn.Open();

                SqlDataReader dr = cmd.ExecuteReader();
                if (!dr.Read())
                {
                    ShowMsg("Facility not found.", "warning");
                    return;
                }

                name = dr["FacilityName"].ToString();
                rate = Convert.ToDecimal(dr["HourlyRate"]);
                status = dr["Status"].ToString();
            }

            pnlResult.Visible = true;

            if (status != "Active")
            {
                lblInfo.Text = name + " | Status: " + status + " (RM " + rate.ToString("N2") + " / hr)";
                lblBase.Text = "RM 0.00";
                lblAdj.Text = "RM 0.00";
                lblPeak.Text = "RM 0.00";
                lblBulk.Text = "RM 0.00";
                lblFinal.Text = "RM 0.00";
                lblNote.Text = "Facility is currently " + status + ", so charge is RM 0.00.";
                return;
            }

            string cat = ddlCategory.SelectedValue;
            decimal baseCost = Math.Round(rate * hrs, 2);
            decimal catAdj = 0;
            string catText = "Public (0%)";

            if (cat == "Member")
            {
                catAdj = -Math.Round(baseCost * 0.15m, 2);
                catText = "Student / Member (-15%)";
            }
            else if (cat == "Tournament")
            {
                catAdj = Math.Round(baseCost * 0.20m, 2);
                catText = "Tournament (+20%)";
            }

            decimal peak = 0;
            if (chkPeak.Checked)
            {
                peak = Math.Round(baseCost * 0.10m, 2);
            }

            decimal bulk = 0;
            if (hrs >= 4)
            {
                bulk = -Math.Round(baseCost * 0.05m, 2);
            }

            decimal totalCost = baseCost + catAdj + peak + bulk;
            if (totalCost < 0)
            {
                totalCost = 0;
            }

            lblInfo.Text = name + " | " + hrs + " hrs x RM " + rate.ToString("N2") + " | " + catText;
            lblBase.Text = "RM " + baseCost.ToString("N2");

            if (catAdj > 0)
                lblAdj.Text = "+ RM " + catAdj.ToString("N2");
            else if (catAdj < 0)
                lblAdj.Text = "- RM " + Math.Abs(catAdj).ToString("N2");
            else
                lblAdj.Text = "RM 0.00";

            if (peak > 0)
                lblPeak.Text = "+ RM " + peak.ToString("N2");
            else
                lblPeak.Text = "RM 0.00";

            if (bulk < 0)
                lblBulk.Text = "- RM " + Math.Abs(bulk).ToString("N2");
            else
                lblBulk.Text = "RM 0.00";

            lblFinal.Text = "RM " + totalCost.ToString("N2");
            lblNote.Text = "Calculated from database rate.";
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadTable();
        }

        protected void btnAll_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlFilterType.SelectedValue = "ALL";
            ddlFilterStatus.SelectedValue = "ALL";
            LoadTable();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
            lblMsg.Visible = false;
        }

        void ClearForm()
        {
            hfId.Value = "";
            txtName.Text = "";
            ddlType.SelectedIndex = 0;
            txtZone.Text = "";
            txtCap.Text = "";
            txtRate.Text = "";
            ddlStatus.SelectedValue = "Active";
            lblFormTitle.Text = "Add New Sports Facility";
            btnSave.Text = "Save Facility";
        }

        void ShowMsg(string text, string type)
        {
            lblMsg.Text = text;
            lblMsg.CssClass = "alert alert-" + type + " d-block rounded-0";
            lblMsg.Visible = true;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
