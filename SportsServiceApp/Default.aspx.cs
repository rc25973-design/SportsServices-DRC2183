using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace SportsServiceApp
{
    public partial class _Default : Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["SportsDBConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            lblFacilityCount.Text = CountOf("SELECT COUNT(*) FROM SportsFacilities");
            lblSessionCount.Text = CountOf("SELECT COUNT(*) FROM FacilitySessions WHERE Status IN ('Scheduled', 'Ongoing')");
            lblBookingCount.Text = CountOf("SELECT COUNT(*) FROM ActivityBookings WHERE BookingStatus IN ('Confirmed', 'Pending')");
            lblCoachCount.Text = CountOf("SELECT COUNT(*) FROM CoachAssignments WHERE Status IN ('Scheduled', 'Ongoing')");
        }

        // A missing table (module not set up yet) shows "-" instead of breaking the home page.
        private string CountOf(string query)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();
                    return Convert.ToInt32(cmd.ExecuteScalar()).ToString();
                }
            }
            catch (SqlException ex)
            {
                System.Diagnostics.Trace.TraceError("Home count failed: " + ex);
                return "-";
            }
        }
    }
}
