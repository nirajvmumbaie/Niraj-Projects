using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace TutorConnect
{
    public partial class TutorDashboard : Page
    {
        private int TutorId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["TutorId"] == null)
            {
                Response.Redirect("TutorLogin.aspx");
                return;
            }

            TutorId = Convert.ToInt32(Session["TutorId"]);

            if (!IsPostBack)
            {
                LoadTutor();
                LoadStats();
            }
        }

        private void LoadTutor()
        {
            using (SqlConnection con = new SqlConnection(
                ConfigurationManager.ConnectionStrings["DB"].ConnectionString))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand(
                    "SELECT FullName FROM Tutors WHERE TutorId = @id", con);
                cmd.Parameters.AddWithValue("@id", TutorId);

                string name = cmd.ExecuteScalar()?.ToString() ?? "Tutor";
                lblTutorName.Text = name;
                lblNavName.Text = name;

                // Store in session for other pages
                Session["TutorName"] = name;
            }
        }

        private void LoadStats()
        {
            using (SqlConnection con = new SqlConnection(
                ConfigurationManager.ConnectionStrings["DB"].ConnectionString))
            {
                con.Open();

                // Total Bookings
                SqlCommand total = new SqlCommand(
                    "SELECT COUNT(*) FROM Bookings WHERE TutorId = @id", con);
                total.Parameters.AddWithValue("@id", TutorId);
                lblTotalBookings.Text = total.ExecuteScalar().ToString();

                // Upcoming (Confirmed/Approved)
                SqlCommand upcoming = new SqlCommand(
                    @"SELECT COUNT(*) FROM Bookings
                      WHERE TutorId = @id
                        AND Status IN ('Approved','Confirmed')
                        AND SessionDate >= CAST(GETDATE() AS DATE)", con);
                upcoming.Parameters.AddWithValue("@id", TutorId);
                lblUpcoming.Text = upcoming.ExecuteScalar().ToString();

                // Average Rating
                SqlCommand rating = new SqlCommand(
                    @"SELECT ISNULL(AVG(CAST(Rating AS FLOAT)), 0)
                      FROM Reviews WHERE TutorId = @id", con);
                rating.Parameters.AddWithValue("@id", TutorId);
                double ratingVal = Convert.ToDouble(rating.ExecuteScalar());
                lblRating.Text = Math.Round(ratingVal, 1).ToString("0.0");

                // Earnings from completed payments
                SqlCommand earnings = new SqlCommand(@"
                    SELECT ISNULL(SUM(P.Amount), 0)
                    FROM   Payments P
                    INNER JOIN Bookings B ON P.BookingId = B.BookingId
                    WHERE  B.TutorId        = @id
                      AND  P.PaymentStatus  = 'Completed'", con);
                earnings.Parameters.AddWithValue("@id", TutorId);
                decimal earningsVal = Convert.ToDecimal(earnings.ExecuteScalar());
                lblEarnings.Text = earningsVal.ToString("N0");
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("TutorLogin.aspx");
        }
    }
}