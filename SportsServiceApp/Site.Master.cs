using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SportsServiceApp
{
    public partial class SiteMaster : MasterPage
    {
        // Runs before the content page loads, so no page data is read for a visitor who is not logged in.
        protected void Page_Init(object sender, EventArgs e)
        {
            if (Session["Username"] == null)
            {
                Response.Redirect("~/Login");
                return;
            }
            lblStaff.Text = Server.HtmlEncode(Session["Username"].ToString());
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login");
        }
    }
}