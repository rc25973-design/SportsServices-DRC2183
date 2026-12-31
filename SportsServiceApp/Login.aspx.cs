using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;

namespace SportsServiceApp
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Username"] != null)
            {
                Response.Redirect("Default.aspx");
            }

            if (!IsPostBack)
            {
                // Fill in the remembered username
                HttpCookie ck = Request.Cookies["Username"];
                if (ck != null)
                {
                    txtUser.Text = HttpUtility.UrlDecode(ck.Value);
                    chkRemember.Checked = true;
                }

                if (Request.QueryString["registered"] == "1")
                {
                    ShowMsg("Account created. You can log in now.", "msg ok");
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string user = "";
            string hash = "";

            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["SportsDBConn"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("SELECT Username, Password FROM Users WHERE Username = @user", conn);
                    cmd.Parameters.AddWithValue("@user", txtUser.Text.Trim());
                    conn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        user = dr["Username"].ToString();
                        hash = dr["Password"].ToString();
                    }
                }
            }
            catch (SqlException ex)
            {
                System.Diagnostics.Trace.TraceError("Login failed: " + ex);
                ShowMsg("Could not reach the database. Please try again later.", "msg bad");
                return;
            }

            // The table stores a hash, so check the typed password against it
            if (!PasswordHasher.Verify(txtPass.Text, hash))
            {
                ShowMsg("Wrong username or password.", "msg bad");
                return;
            }

            // Remember the username only, never the password
            HttpCookie ck = new HttpCookie("Username", HttpUtility.UrlEncode(user));
            ck.HttpOnly = true;
            ck.Expires = chkRemember.Checked ? DateTime.Now.AddDays(30) : DateTime.Now.AddDays(-1);
            Response.Cookies.Add(ck);

            Session["Username"] = user;
            Response.Redirect("Default.aspx");
        }

        private void ShowMsg(string text, string css)
        {
            lblMsg.Text = text;
            lblMsg.CssClass = css;
            lblMsg.Visible = true;
        }
    }
}
