using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace TutorConnect
{
    public partial class SessionDetails : Page
    {
        private string ConnStr =>
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        private int StudentId =>
            Session["StudentId"] != null ? Convert.ToInt32(Session["StudentId"]) : 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (StudentId == 0)
            {
                Response.Redirect("StudentLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                if (!int.TryParse(Request.QueryString["BookingId"], out int bookingId) || bookingId == 0)
                {
                    Response.Redirect("MyRequest.aspx");
                    return;
                }

                LoadSessionDetails(bookingId);
            }
        }

        private void LoadSessionDetails(int bookingId)
        {
            const string sql = @"
                SELECT
                    b.BookingId,
                    b.Subject,
                    b.SessionDate,
                    b.SessionStartTime,
                    b.SessionDurationMinutes,
                    b.Status                             AS BookingStatus,
                    t.FullName                           AS TutorName,
                    t.Email                              AS TutorEmail,
                    ISNULL(t.Subject1,        'General') AS TutorSubject,
                    ISNULL(t.Rating,          0)         AS TutorRating,
                    ISNULL(s.MeetingLink,     '')        AS MeetingLink,
                    ISNULL(s.MeetingPlatform, 'Online')  AS MeetingPlatform,
                    ISNULL(s.Password,        '')        AS MeetingPassword,
                    ISNULL(s.Status,          'Scheduled') AS SessionStatus,
                    ISNULL(s.TutorStarted,    0)         AS TutorStarted,
                    ISNULL(s.StudentJoined,   0)         AS StudentJoined,
                    ISNULL(s.SessionStartTime,'')        AS ActualStartTime,
                    ISNULL(s.SessionEndTime,  '')        AS ActualEndTime
                FROM  Bookings b
                INNER JOIN Tutors   t ON t.TutorId   = b.TutorId
                LEFT  JOIN Sessions s ON s.BookingId = b.BookingId
                WHERE b.BookingId = @BookingId
                  AND b.StudentId = @StudentId";

            using (var con = new SqlConnection(ConnStr))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@BookingId", bookingId);
                cmd.Parameters.AddWithValue("@StudentId", StudentId);
                con.Open();

                using (var dr = cmd.ExecuteReader())
                {
                    if (!dr.Read())
                    {
                        Response.Redirect("MyRequest.aspx");
                        return;
                    }

                    // Tutor info
                    string tutorName = dr["TutorName"].ToString();
                    litTutorName.Text = tutorName;
                    litTutorInitial.Text = tutorName.Length > 0
                        ? tutorName.Substring(0, 1).ToUpper() : "T";
                    litTutorSubject.Text = dr["TutorSubject"].ToString();
                    litTutorEmail.Text = dr["TutorEmail"].ToString();
                    litTutorRating.Text = Convert.ToDouble(dr["TutorRating"]).ToString("0.0");

                    // Session basics
                    litSubject.Text = dr["Subject"].ToString();
                    litPlatform.Text = dr["MeetingPlatform"].ToString();
                    litStatus.Text = dr["BookingStatus"].ToString();
                    litSessionStatus.Text = dr["SessionStatus"].ToString();

                    // Activity
                    bool tutorStarted = Convert.ToBoolean(dr["TutorStarted"]);
                    bool studentJoined = Convert.ToBoolean(dr["StudentJoined"]);
                    litSessionActivity.Text = tutorStarted
                        ? (studentJoined
                            ? "Tutor started · Student joined"
                            : "Tutor started · Waiting for student")
                        : "Not started yet";

                    // Date / Time (from Bookings)
                    DateTime date = Convert.ToDateTime(dr["SessionDate"]);
                    TimeSpan time = TimeSpan.Parse(dr["SessionStartTime"].ToString());
                    int dur = Convert.ToInt32(dr["SessionDurationMinutes"]);
                    DateTime start = date.Add(time);
                    DateTime end = start.AddMinutes(dur);

                    string timeStr = start.ToString("h:mm tt") + " - " + end.ToString("h:mm tt");
                    string durStr = dur + " minutes";

                    litDate.Text = date.ToString("dddd, MMMM d, yyyy");
                    litTime.Text = timeStr;
                    litDuration.Text = durStr;
                    litTimeRepeat.Text = timeStr;
                    litDurationRepeat.Text = durStr;

                    // Meeting credentials
                    // Sessions table has: MeetingLink, MeetingPlatform, Password
                    // No MeetingId column exists — show session ID instead
                    string password = dr["MeetingPassword"].ToString();
                    string link = dr["MeetingLink"].ToString();

                    litMeetingId.Text = "Session #" + bookingId.ToString();
                    litPassword.Text = !string.IsNullOrWhiteSpace(password) ? password : "Not set";

                    if (!string.IsNullOrWhiteSpace(link))
                    {
                        ancMeetingLink.HRef = link;
                        litMeetingLinkText.Text = link.Length > 42
                            ? link.Substring(0, 42) + "..." : link;

                        btnJoin.HRef = link;
                        btnJoin.Target = "_blank";
                        litJoinLabel.Text = "Join on " + dr["MeetingPlatform"].ToString();
                    }
                    else
                    {
                        ancMeetingLink.HRef = "#";
                        litMeetingLinkText.Text = "Not available yet";
                        btnJoin.Visible = false;
                        pnlNoLink.Visible = true;
                    }
                }
            }
        }
    }
}