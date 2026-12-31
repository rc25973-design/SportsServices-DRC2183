using System;
using System.Configuration;
using System.Data.SqlClient;

namespace SportsServiceApp
{
    public partial class Register : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["SportsDBConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Username"] != null)
            {
                Response.Redirect("~/");
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                using (SqlCommand cmd = new SqlCommand(@"INSERT INTO Users (FullName, Username, Email, Password)
                                                         VALUES (@FullName, @Username, @Email, @Password)", con))
                {
                    cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Password", PasswordHasher.Hash(txtPassword.Text));
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            catch (SqlException ex) when (ex.Number == 2627 || ex.Number == 2601)
            {
                ShowError("That username is already taken. Choose another one.");
                return;
            }
            catch (SqlException ex)
            {
                System.Diagnostics.Trace.TraceError("Register failed: " + ex);
                ShowError("Could not create the account. Please try again later.");
                return;
            }

            Response.Redirect("~/Login?registered=1");
        }

        private void ShowError(string message)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-danger d-block rounded-0";
            lblMessage.Visible = true;
        }
    }
}
