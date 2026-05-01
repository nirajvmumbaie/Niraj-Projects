using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace TutorConnect
{
    public partial class StudentSession : System.Web.UI.Page
    {
        private readonly string cs = ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        // ─────────────────────────────────────────────
        //  PAGE LOAD
        // ─────────────────────────────────────────────
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["StudentId"] == null)
                Response.Redirect("StudentLogin.aspx");

            if (!IsPostBack)
            {
                LoadStudentProfile();
                LoadStats();
                LoadUpcomingSessions(null);
                LoadLastSessionForReview();
            }
        }

        // ─────────────────────────────────────────────
        //  STUDENT PROFILE
        // ─────────────────────────────────────────────
        private void LoadStudentProfile()
        {
            using (SqlConnection conn = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT FullName FROM Students WHERE StudentId = @Id", conn);
                cmd.Parameters.AddWithValue("@Id", Session["StudentId"]);
                conn.Open();
                object result = cmd.ExecuteScalar();
                if (result != null)
                {
                    string name = result.ToString();
                    litStudentName.Text = name;
                    litStudentInitial.Text = name.Length > 0 ? name.Substring(0, 1).ToUpper() : "S";
                }
            }
        }

        // ─────────────────────────────────────────────
        //  STAT CARDS
        // ─────────────────────────────────────────────
        private void LoadStats()
        {
            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();
                int studentId = Convert.ToInt32(Session["StudentId"]);

                // Upcoming sessions count
                SqlCommand c1 = new SqlCommand(
                    @"SELECT COUNT(*) FROM Bookings
                      WHERE StudentId = @S
                        AND Status IN ('Confirmed','Pending')
                        AND SessionDate >= CAST(GETDATE() AS DATE)", conn);
                c1.Parameters.AddWithValue("@S", studentId);
                int upcoming = (int)c1.ExecuteScalar();
                litUpcoming.Text = upcoming.ToString();
                litTotalUpcoming.Text = upcoming.ToString();

                // Upcoming this week
                SqlCommand c1w = new SqlCommand(
                    @"SELECT COUNT(*) FROM Bookings
                      WHERE StudentId = @S
                        AND Status IN ('Confirmed','Pending')
                        AND SessionDate >= CAST(GETDATE() AS DATE)
                        AND SessionDate <= DATEADD(DAY, 7, CAST(GETDATE() AS DATE))", conn);
                c1w.Parameters.AddWithValue("@S", studentId);
                litUpcomingWeek.Text = ((int)c1w.ExecuteScalar()).ToString();

                // Completed sessions
                SqlCommand c2 = new SqlCommand(
                    @"SELECT COUNT(*) FROM Bookings
                      WHERE StudentId = @S AND Status = 'Completed'", conn);
                c2.Parameters.AddWithValue("@S", studentId);
                litCompleted.Text = ((int)c2.ExecuteScalar()).ToString();

                // Total hours learned
                SqlCommand c3 = new SqlCommand(
                    @"SELECT ISNULL(SUM(b.SessionDurationMinutes), 0)
                      FROM Bookings b
                      WHERE b.StudentId = @S AND b.Status = 'Completed'", conn);
                c3.Parameters.AddWithValue("@S", studentId);
                double totalMins = Convert.ToDouble(c3.ExecuteScalar());
                litTotalHours.Text = (totalMins / 60.0).ToString("0.#");

                // Next session countdown
                SqlCommand c4 = new SqlCommand(
                    @"SELECT TOP 1
                        CAST(b.SessionDate AS DATETIME)
                        + CAST(b.SessionStartTime AS DATETIME)
                      FROM Bookings b
                      WHERE b.StudentId = @S
                        AND b.Status IN ('Confirmed','Pending')
                        AND b.SessionDate >= CAST(GETDATE() AS DATE)
                      ORDER BY b.SessionDate, b.SessionStartTime", conn);
                c4.Parameters.AddWithValue("@S", studentId);
                object nextDt = c4.ExecuteScalar();
                if (nextDt != null && nextDt != DBNull.Value)
                {
                    DateTime next = Convert.ToDateTime(nextDt);
                    hfCountdown.Value = next.ToString("o");
                    litNextSession.Text = "<span id='countdownDisplay'>--:--:--</span>";
                }
                else
                {
                    litNextSession.Text = "No session";
                }
            }
        }

        // ─────────────────────────────────────────────
        //  LOAD UPCOMING SESSIONS REPEATER
        // ─────────────────────────────────────────────
        private void LoadUpcomingSessions(string filter)
        {
            using (SqlConnection conn = new SqlConnection(cs))
            {
                string sql =
                    @"SELECT
                        b.BookingId,
                        b.Subject,
                        b.SessionDate,
                        b.SessionStartTime,
                        b.SessionDurationMinutes,
                        b.Status          AS BookingStatus,
                        t.FullName        AS TutorName,
                        t.Rating          AS TutorRating,
                        t.ProfileImage    AS TutorImage,
                        ISNULL(s.MeetingLink, '#')      AS MeetingLink,
                        ISNULL(s.MeetingPlatform,'Online') AS MeetingPlatform,
                        ISNULL(s.Status,'')             AS SessionStatus
                      FROM Bookings b
                      INNER JOIN Tutors t ON t.TutorId = b.TutorId
                      LEFT  JOIN Sessions s ON s.BookingId = b.BookingId
                      WHERE b.StudentId = @S
                        AND b.Status IN ('Confirmed','Pending')
                        AND b.SessionDate >= CAST(GETDATE() AS DATE)";

                if (!string.IsNullOrWhiteSpace(filter))
                    sql += " AND t.FullName LIKE @Filter";

                sql += " ORDER BY b.SessionDate, b.SessionStartTime";

                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                da.SelectCommand.Parameters.AddWithValue("@S", Session["StudentId"]);
                if (!string.IsNullOrWhiteSpace(filter))
                    da.SelectCommand.Parameters.AddWithValue("@Filter", "%" + filter + "%");

                DataTable dt = new DataTable();
                da.Fill(dt);

                // Add computed columns
                dt.Columns.Add("SessionDateLabel", typeof(string));
                dt.Columns.Add("SessionTimeLabel", typeof(string));
                dt.Columns.Add("IsLive", typeof(bool));

                foreach (DataRow row in dt.Rows)
                {
                    DateTime date = Convert.ToDateTime(row["SessionDate"]);
                    TimeSpan time = TimeSpan.Parse(row["SessionStartTime"].ToString());
                    int dur = Convert.ToInt32(row["SessionDurationMinutes"]);
                    DateTime start = date.Add(time);
                    DateTime end = start.AddMinutes(dur);
                    bool isToday = date.Date == DateTime.Today;

                    row["SessionDateLabel"] = isToday
                        ? "Today, " + date.ToString("MMM d")
                        : IsTomorrow(date)
                            ? "Tomorrow, " + date.ToString("MMM d")
                            : date.ToString("ddd, MMM d");

                    row["SessionTimeLabel"] = start.ToString("h:mm tt") +
                                              " (" + dur + " mins)";

                    row["IsLive"] = DateTime.Now >= start && DateTime.Now <= end
                                    && row["SessionStatus"].ToString() == "Live";
                }

                rptSessions.DataSource = dt;
                rptSessions.DataBind();
                pnlNoSessions.Visible = dt.Rows.Count == 0;
            }
        }

        private static bool IsTomorrow(DateTime d)
            => d.Date == DateTime.Today.AddDays(1);

        // ─────────────────────────────────────────────
        //  LAST SESSION FOR REVIEW WIDGET
        // ─────────────────────────────────────────────
        private void LoadLastSessionForReview()
        {
            using (SqlConnection conn = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    @"SELECT TOP 1
                        b.BookingId,
                        b.TutorId,
                        t.FullName AS TutorName
                      FROM Bookings b
                      INNER JOIN Tutors t ON t.TutorId = b.TutorId
                      WHERE b.StudentId = @S
                        AND b.Status = 'Completed'
                        AND NOT EXISTS (
                            SELECT 1 FROM Reviews r
                            WHERE r.BookingId = b.BookingId
                              AND r.StudentId = @S
                        )
                      ORDER BY b.SessionDate DESC", conn);
                cmd.Parameters.AddWithValue("@S", Session["StudentId"]);
                conn.Open();

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    litLastTutorName.Text = dr["TutorName"].ToString();
                    hfReviewBookingId.Value = dr["BookingId"].ToString();
                    hfReviewTutorId.Value = dr["TutorId"].ToString();
                }
                else
                {
                    litLastTutorName.Text = "your tutor";
                }
            }
        }

        // ─────────────────────────────────────────────
        //  FILTER TEXT CHANGED
        // ─────────────────────────────────────────────
        protected void txtFilter_TextChanged(object sender, EventArgs e)
        {
            LoadUpcomingSessions(txtFilter.Text.Trim());
        }

        // ─────────────────────────────────────────────
        //  SESSION CARD COMMANDS
        // ─────────────────────────────────────────────
        protected void rptSessions_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "JoinSession")
            {
                string link = e.CommandArgument.ToString();
                if (!string.IsNullOrWhiteSpace(link) && link != "#")
                    Response.Redirect(link);
            }
            else if (e.CommandName == "ViewDetails")
            {
                Response.Redirect("SessionDetails.aspx?BookingId=" + e.CommandArgument);
            }
        }

        // ─────────────────────────────────────────────
        //  SUBMIT REVIEW
        // ─────────────────────────────────────────────
        protected void btnSubmitReview_Click(object sender, EventArgs e)
        {
            int rating = Convert.ToInt32(hfRating.Value);
            if (rating == 0)
            {
                pnlReviewError.Visible = true;
                pnlReviewToast.Visible = false;
                litReviewError.Text = "Please select a star rating.";
                return;
            }
            if (hfReviewBookingId.Value == "0" || string.IsNullOrEmpty(hfReviewBookingId.Value))
            {
                pnlReviewError.Visible = true;
                pnlReviewToast.Visible = false;
                litReviewError.Text = "No completed session found to review.";
                return;
            }

            using (SqlConnection conn = new SqlConnection(cs))
            {
                conn.Open();

                // Duplicate check
                SqlCommand chk = new SqlCommand(
                    @"SELECT COUNT(*) FROM Reviews
                      WHERE BookingId = @B AND StudentId = @S", conn);
                chk.Parameters.AddWithValue("@B", Convert.ToInt32(hfReviewBookingId.Value));
                chk.Parameters.AddWithValue("@S", Session["StudentId"]);
                if ((int)chk.ExecuteScalar() > 0)
                {
                    pnlReviewError.Visible = true;
                    pnlReviewToast.Visible = false;
                    litReviewError.Text = "You have already reviewed this session.";
                    return;
                }

                SqlCommand cmd = new SqlCommand(
                    @"INSERT INTO Reviews
                        (BookingId, TutorId, StudentId, Rating, ReviewText, CreatedAt)
                      VALUES (@B, @T, @S, @R, @Rv, GETDATE())", conn);
                cmd.Parameters.AddWithValue("@B", Convert.ToInt32(hfReviewBookingId.Value));
                cmd.Parameters.AddWithValue("@T", Convert.ToInt32(hfReviewTutorId.Value));
                cmd.Parameters.AddWithValue("@S", Session["StudentId"]);
                cmd.Parameters.AddWithValue("@R", rating);
                cmd.Parameters.AddWithValue("@Rv", txtReviewComment.Text.Trim());
                cmd.ExecuteNonQuery();

                // Update Tutor average rating
                SqlCommand upd = new SqlCommand(
                    @"UPDATE Tutors SET Rating =
                        (SELECT AVG(CAST(Rating AS FLOAT)) FROM Reviews WHERE TutorId = @T)
                      WHERE TutorId = @T", conn);
                upd.Parameters.AddWithValue("@T", Convert.ToInt32(hfReviewTutorId.Value));
                upd.ExecuteNonQuery();
            }

            txtReviewComment.Text = "";
            hfRating.Value = "0";
            pnlReviewToast.Visible = true;
            pnlReviewError.Visible = false;
            litReviewToast.Text = "Review submitted successfully! Thank you.";

            LoadLastSessionForReview();
        }
    }
}