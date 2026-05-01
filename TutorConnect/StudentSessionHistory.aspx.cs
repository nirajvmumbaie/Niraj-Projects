using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace TutorConnect
{
    public partial class StudentSessionHistory : System.Web.UI.Page
    {
        private readonly string conStr =
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["StudentID"] == null)
            {
                Response.Redirect("StudentLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadSummary();
                LoadSessions();
            }
        }

        private void LoadSummary()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"
                SELECT s.Status, COUNT(*) Total
                FROM Sessions s
                INNER JOIN Bookings b ON s.BookingId = b.BookingId
                WHERE b.StudentId = @StudentId
                GROUP BY s.Status";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@StudentId", Session["StudentID"]);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                int completed = 0, pending = 0, ongoing = 0, cancelled = 0;

                while (dr.Read())
                {
                    string status = dr["Status"].ToString();
                    int total = Convert.ToInt32(dr["Total"]);

                    switch (status)
                    {
                        case "Completed": completed = total; break;
                        case "Pending": pending = total; break;
                        case "Ongoing": ongoing = total; break;
                        case "Cancelled": cancelled = total; break;
                    }
                }

                lblCompleted.Text = completed.ToString();
                lblPending.Text = pending.ToString();
                lblOngoing.Text = ongoing.ToString();
                lblCancelled.Text = cancelled.ToString();
            }
        }

        private void LoadSessions()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"
                SELECT s.SessionId,
                       b.Subject,
                       b.SessionDate,
                       b.SessionStartTime,
                       b.SessionDurationMinutes,
                       s.Status
                FROM Sessions s
                INNER JOIN Bookings b ON s.BookingId = b.BookingId
                WHERE b.StudentId = @StudentId
                ORDER BY b.SessionDate DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@StudentId", Session["StudentID"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvSessions.DataSource = dt;
                gvSessions.DataBind();
            }
        }

        protected void gvSessions_PageIndexChanging(
            object sender,
            System.Web.UI.WebControls.GridViewPageEventArgs e)
        {
            gvSessions.PageIndex = e.NewPageIndex;
            LoadSessions();
        }
    }
}
