using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TutorConnect
{
    public partial class TutorBookings : Page
    {
        private readonly string cs =
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["TutorId"] == null)
            {
                Response.Redirect("TutorLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                lblTutorName.Text = Session["TutorName"]?.ToString() ?? "Tutor";
                AutoCompleteSessions();
                LoadAll();
            }
        }

        private void LoadAll()
        {
            LoadByStatus("Pending", rptPending, pnlNoPending, lblPendingCount);
            LoadByStatus("Confirmed", rptConfirmed, pnlNoConfirmed, lblConfirmedCount);
            LoadByStatus("Completed", rptCompleted, pnlNoCompleted, lblCompletedCount);
            LoadByStatus("Rejected", null, null, lblRejectedCount);
        }

        private void LoadByStatus(string status, Repeater rpt,
                                   Panel pnlEmpty, Label lblCount)
        {
            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand(@"
                SELECT B.BookingId,
                       B.Subject,
                       B.SessionDate,
                       B.SessionStartTime,
                       S.FullName AS StudentName
                FROM   Bookings B
                INNER JOIN Students S ON B.StudentId = S.StudentId
                WHERE  B.TutorId = @T
                  AND  B.Status  = @S
                ORDER  BY B.SessionDate DESC", con))
            {
                cmd.Parameters.AddWithValue("@T", Session["TutorId"]);
                cmd.Parameters.AddWithValue("@S", status);

                DataTable dt = new DataTable();
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    da.Fill(dt);

                if (lblCount != null)
                    lblCount.Text = dt.Rows.Count.ToString();

                if (rpt != null)
                {
                    rpt.Visible = dt.Rows.Count > 0;
                    rpt.DataSource = dt;
                    rpt.DataBind();
                }

                if (pnlEmpty != null)
                    pnlEmpty.Visible = dt.Rows.Count == 0;
            }
        }

        protected void rptPending_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int bookingId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "Accept")
                UpdateBookingStatus(bookingId, "Confirmed");
            else if (e.CommandName == "Reject")
                UpdateBookingStatus(bookingId, "Rejected");

            LoadAll();
        }

        protected void rptConfirmed_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Complete")
            {
                int bookingId = Convert.ToInt32(e.CommandArgument);
                CompleteSession(bookingId);
                LoadAll();
            }
        }

        private void UpdateBookingStatus(int bookingId, string status)
        {
            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand(
                "UPDATE Bookings SET Status = @S, UpdatedAt = GETDATE() WHERE BookingId = @B", con))
            {
                cmd.Parameters.AddWithValue("@S", status);
                cmd.Parameters.AddWithValue("@B", bookingId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void CompleteSession(int bookingId)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                using (SqlCommand cmd = new SqlCommand(
                    "UPDATE Bookings SET Status = 'Completed', UpdatedAt = GETDATE() WHERE BookingId = @B", con))
                {
                    cmd.Parameters.AddWithValue("@B", bookingId);
                    cmd.ExecuteNonQuery();
                }

                using (SqlCommand cmd = new SqlCommand(
                    "UPDATE Sessions SET Status = 'Completed', SessionEndTime = GETDATE() WHERE BookingId = @B", con))
                {
                    cmd.Parameters.AddWithValue("@B", bookingId);
                    cmd.ExecuteNonQuery();
                }
            }
        }

        private void AutoCompleteSessions()
        {
            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand(@"
                UPDATE Bookings
                SET    Status    = 'Completed',
                       UpdatedAt = GETDATE()
                WHERE  Status    = 'Confirmed'
                  AND  DATEADD(MINUTE, SessionDurationMinutes,
                           CAST(SessionDate AS DATETIME)
                           + CAST(SessionStartTime AS DATETIME)
                       ) < GETDATE()", con))
            {
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}