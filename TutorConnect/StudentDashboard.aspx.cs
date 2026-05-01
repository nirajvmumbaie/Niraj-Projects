using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;

namespace TutorConnect
{
    public partial class StudentDashboard : Page
    {
        public string PerformanceJson { get; private set; } = "[65,70,60,80,72,85,78]";

        private readonly string _cs =
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        // ─────────────────────────────────────────────────────────────────────
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["StudentId"] == null)
            {
                Response.Redirect("StudentLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                int sid = GetStudentId();
                string name = Convert.ToString(Session["StudentName"]);

                lblStudentName.Text = name;
                lblHeroName.Text = name.Contains(" ") ? name.Split(' ')[0] : name;
                lblAvatarInitial.Text = name.Length > 0 ? name[0].ToString().ToUpper() : "S";

                LoadStats(sid);
                LoadUpcomingSessions(sid);
                LoadAssignments(sid);
                LoadActivityLog(sid);
                LoadCompletedSessions(sid);
                LoadPerformanceChart(sid);
            }
        }

        // ─────────────────────────────────────────────────────────────────────
        // KPI STATS
        // ─────────────────────────────────────────────────────────────────────
        private void LoadStats(int sid)
        {
            using (SqlConnection con = new SqlConnection(_cs))
            {
                const string sql = @"
                    SELECT
                        (SELECT COUNT(*)
                         FROM   Bookings
                         WHERE  StudentId  = @sid
                           AND  Status     = 'Approved'
                           AND  SessionDate >= CAST(GETDATE() AS DATE))           AS UpcomingSessions,

                        (SELECT COUNT(*)
                         FROM   Bookings
                         WHERE  StudentId = @sid
                           AND  Status   = 'Completed')                           AS CompletedLessons,

                        (SELECT COUNT(*)
                         FROM   Bookings
                         WHERE  StudentId = @sid)                                 AS TotalBookings,

                        (SELECT COUNT(*)
                         FROM   StudentAssignments
                         WHERE  StudentId = @sid
                           AND  DueDate  >= CAST(GETDATE() AS DATE))              AS PendingAssignments,

                        (SELECT COUNT(*)
                         FROM   Notifications
                         WHERE  StudentId = @sid
                           AND  IsRead   = 0)                                     AS UnreadNotifs";

                try
                {
                    SqlCommand cmd = new SqlCommand(sql, con);
                    cmd.Parameters.AddWithValue("@sid", sid);
                    con.Open();

                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            int upcoming = ToInt(dr["UpcomingSessions"]);
                            int completed = ToInt(dr["CompletedLessons"]);
                            int total = ToInt(dr["TotalBookings"]);
                            int pendingA = ToInt(dr["PendingAssignments"]);
                            int notifs = ToInt(dr["UnreadNotifs"]);

                            int progress = total > 0
                                ? (int)Math.Round(completed * 100.0 / total) : 0;

                            lblUpcomingSessions.Text = upcoming.ToString();
                            lblUpcomingCount.Text = upcoming.ToString();
                            lblCompleted.Text = completed.ToString();
                            lblPendingAssignments.Text = pendingA.ToString();
                            lblProgress.Text = progress.ToString();

                            lblNotifCount.Text = notifs.ToString();
                            lblNotifCount.Visible = notifs > 0;
                        }
                    }
                }
                catch (SqlException ex) { Log("LoadStats", ex); }
            }
        }

        // ─────────────────────────────────────────────────────────────────────
        // UPCOMING SESSIONS
        // ─────────────────────────────────────────────────────────────────────
        private void LoadUpcomingSessions(int sid)
        {
            using (SqlConnection con = new SqlConnection(_cs))
            {
                const string sql = @"
                    SELECT TOP 3
                        b.BookingId,
                        b.Subject,
                        b.SessionDate,
                        b.SessionStartTime,
                        b.SessionDurationMinutes,
                        t.FullName                                         AS TutorName,
                        t.ProfileImage                                     AS TutorImage,
                        ISNULL(s.MeetingLink, '')                          AS MeetingLink,
                        ISNULL(s.MeetingPlatform, '')                      AS MeetingPlatform,
                        ISNULL(CAST(s.StudentJoined AS INT), 0)            AS StudentJoined,
                        CONVERT(VARCHAR, b.SessionDate, 107) + '  |  ' +
                            LEFT(CONVERT(VARCHAR, b.SessionStartTime, 108), 5) AS SessionTime
                    FROM   Bookings b
                    INNER JOIN Tutors   t ON t.TutorId   = b.TutorId
                    LEFT  JOIN Sessions s ON s.BookingId = b.BookingId
                    WHERE  b.StudentId  = @sid
                      AND  b.Status     = 'Approved'
                      AND  b.SessionDate >= CAST(GETDATE() AS DATE)
                    ORDER BY b.SessionDate ASC, b.SessionStartTime ASC";

                try
                {
                    SqlDataAdapter da = new SqlDataAdapter(Cmd(sql, sid, con));
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptUpcoming.DataSource = dt;
                    rptUpcoming.DataBind();
                    lblNoUpcoming.Visible = dt.Rows.Count == 0;
                }
                catch (SqlException ex)
                {
                    Log("LoadUpcomingSessions", ex);
                    lblNoUpcoming.Visible = true;
                }
            }
        }

        // ─────────────────────────────────────────────────────────────────────
        // ASSIGNMENTS OVERVIEW
        // ─────────────────────────────────────────────────────────────────────
        private void LoadAssignments(int sid)
        {
            using (SqlConnection con = new SqlConnection(_cs))
            {
                const string sql = @"
                    SELECT TOP 5
                        sa.Id,
                        sa.Title,
                        sa.AssignedBy,
                        sa.AssignedDate,
                        sa.DueDate,
                        CASE
                            WHEN sa.DueDate <  CAST(GETDATE() AS DATE) THEN 'Overdue'
                            WHEN sa.DueDate =  CAST(GETDATE() AS DATE) THEN 'Due Today'
                            ELSE 'In Progress'
                        END AS Status
                    FROM   StudentAssignments sa
                    WHERE  sa.StudentId = @sid
                    ORDER BY sa.DueDate ASC";

                try
                {
                    SqlDataAdapter da = new SqlDataAdapter(Cmd(sql, sid, con));
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptAssignments.DataSource = dt;
                    rptAssignments.DataBind();
                    lblNoAssignments.Visible = dt.Rows.Count == 0;
                }
                catch (SqlException ex)
                {
                    Log("LoadAssignments", ex);
                    rptAssignments.DataSource = new DataTable();
                    rptAssignments.DataBind();
                    lblNoAssignments.Visible = true;
                }
            }
        }

        // ─────────────────────────────────────────────────────────────────────
        // ACTIVITY LOG
        // ─────────────────────────────────────────────────────────────────────
        private void LoadActivityLog(int sid)
        {
            using (SqlConnection con = new SqlConnection(_cs))
            {
                const string sql = @"
                    SELECT TOP 5 Icon, Description,
                        CASE
                            WHEN DATEDIFF(MINUTE, EventTime, GETDATE()) < 60
                                THEN CAST(DATEDIFF(MINUTE, EventTime, GETDATE()) AS VARCHAR) + ' minutes ago'
                            WHEN DATEDIFF(HOUR, EventTime, GETDATE()) < 24
                                THEN CAST(DATEDIFF(HOUR, EventTime, GETDATE()) AS VARCHAR) + ' hours ago'
                            WHEN DATEDIFF(DAY, EventTime, GETDATE()) = 1
                                THEN 'Yesterday'
                            ELSE CAST(DATEDIFF(DAY, EventTime, GETDATE()) AS VARCHAR) + ' days ago'
                        END AS TimeAgo
                    FROM (
                        SELECT 'fa-solid fa-bell'         AS Icon,
                               n.Message                  AS Description,
                               n.CreatedAt                AS EventTime
                        FROM   Notifications n
                        WHERE  n.StudentId = @sid

                        UNION ALL

                        SELECT 'fa-solid fa-star',
                               'Review submitted for: ' + b.Subject,
                               r.CreatedAt
                        FROM   Reviews r
                        INNER JOIN Bookings b ON b.BookingId = r.BookingId
                        WHERE  r.StudentId = @sid

                        UNION ALL

                        SELECT 'fa-solid fa-circle-check',
                               'Session completed: ' + b.Subject,
                               b.UpdatedAt
                        FROM   Bookings b
                        WHERE  b.StudentId = @sid
                          AND  b.Status    = 'Completed'

                        UNION ALL

                        SELECT 'fa-solid fa-circle-question',
                               'Quiz completed — Score: ' + CAST(qa.Marks AS VARCHAR),
                               qa.CompletionDate
                        FROM   QuizAttempts qa
                        WHERE  qa.StudentId       = @sid
                          AND  qa.CompletionDate IS NOT NULL
                    ) AS A
                    ORDER BY EventTime DESC";

                try
                {
                    SqlDataAdapter da = new SqlDataAdapter(Cmd(sql, sid, con));
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptActivity.DataSource = dt;
                    rptActivity.DataBind();
                }
                catch (SqlException ex) { Log("LoadActivityLog", ex); }
            }
        }

        // ─────────────────────────────────────────────────────────────────────
        // COMPLETED SESSIONS
        // ─────────────────────────────────────────────────────────────────────
        private void LoadCompletedSessions(int sid)
        {
            using (SqlConnection con = new SqlConnection(_cs))
            {
                const string sql = @"
                    SELECT TOP 5
                        b.BookingId,
                        b.Subject,
                        b.TotalAmount,
                        b.SessionDurationMinutes,
                        CONVERT(VARCHAR, b.SessionDate, 107) AS SessionDate,
                        t.FullName                           AS TutorName,
                        t.ProfileImage                       AS TutorImage,
                        CASE
                            WHEN EXISTS (
                                SELECT 1 FROM Reviews r
                                WHERE  r.BookingId = b.BookingId
                            ) THEN 0 ELSE 1
                        END                                  AS CanReview
                    FROM   Bookings b
                    INNER JOIN Tutors t ON t.TutorId = b.TutorId
                    WHERE  b.StudentId = @sid
                      AND  b.Status   = 'Completed'
                    ORDER BY b.SessionDate DESC";

                try
                {
                    SqlDataAdapter da = new SqlDataAdapter(Cmd(sql, sid, con));
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptCompleted.DataSource = dt;
                    rptCompleted.DataBind();
                }
                catch (SqlException ex) { Log("LoadCompletedSessions", ex); }
            }
        }

        // ─────────────────────────────────────────────────────────────────────
        // PERFORMANCE CHART
        // ─────────────────────────────────────────────────────────────────────
        private void LoadPerformanceChart(int sid)
        {
            int[] data = { 65, 70, 60, 80, 72, 85, 78 };

            const string sqlQuiz = @"
                SELECT DATEPART(WEEKDAY, CompletionDate) AS DayNum,
                       AVG(CAST(Marks AS FLOAT))         AS Value
                FROM   QuizAttempts
                WHERE  StudentId      = @sid
                  AND  CompletionDate >= DATEADD(DAY, -7, GETDATE())
                  AND  CompletionDate IS NOT NULL
                GROUP BY DATEPART(WEEKDAY, CompletionDate)";

            const string sqlBook = @"
                SELECT DATEPART(WEEKDAY, SessionDate) AS DayNum,
                       COUNT(*) * 20                  AS Value
                FROM   Bookings
                WHERE  StudentId   = @sid
                  AND  Status      = 'Completed'
                  AND  SessionDate >= DATEADD(DAY, -7, GETDATE())
                GROUP BY DATEPART(WEEKDAY, SessionDate)";

            using (SqlConnection con = new SqlConnection(_cs))
            {
                foreach (string sql in new[] { sqlQuiz, sqlBook })
                {
                    try
                    {
                        SqlDataAdapter da = new SqlDataAdapter(Cmd(sql, sid, con));
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        if (dt.Rows.Count > 0)
                        {
                            data = new int[7];
                            foreach (DataRow row in dt.Rows)
                            {
                                int dow = Convert.ToInt32(row["DayNum"]);
                                int idx = (dow == 1) ? 6 : dow - 2;
                                if (idx >= 0 && idx < 7)
                                    data[idx] = Math.Min(100,
                                        (int)Math.Round(Convert.ToDouble(row["Value"])));
                            }
                            break;
                        }
                    }
                    catch (SqlException) { /* try fallback */ }
                }
            }

            var sb = new StringBuilder("[");
            for (int i = 0; i < data.Length; i++)
            {
                sb.Append(data[i]);
                if (i < data.Length - 1) sb.Append(',');
            }
            sb.Append(']');
            PerformanceJson = sb.ToString();
        }

        // ─────────────────────────────────────────────────────────────────────
        // ASPX HELPER METHODS
        // ─────────────────────────────────────────────────────────────────────

        protected string GetInitials(string fullName)
        {
            if (string.IsNullOrWhiteSpace(fullName)) return "T";
            string[] p = fullName.Trim().Split(
                new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            return p.Length >= 2
                ? $"{p[0][0]}{p[1][0]}".ToUpper()
                : p[0][0].ToString().ToUpper();
        }

        protected string GetBadgeClass(string status)
        {
            switch ((status ?? "").Trim().ToLower())
            {
                case "overdue": return "badge-overdue";
                case "completed": return "badge-completed";
                case "due today": return "badge-warning";
                default: return "badge-progress";
            }
        }

        protected string GetJoinHref(object meetingLink, object bookingId)
        {
            string link = meetingLink?.ToString() ?? "";
            return !string.IsNullOrWhiteSpace(link)
                ? link
                : "SessionRoom.aspx?bookingId=" + bookingId;
        }

        // ─────────────────────────────────────────────────────────────────────
        // PRIVATE UTILITIES
        // ─────────────────────────────────────────────────────────────────────

        private int GetStudentId() => Convert.ToInt32(Session["StudentId"]);

        private static int ToInt(object v) =>
            v == null || v == DBNull.Value ? 0 : Convert.ToInt32(v);

        private static SqlCommand Cmd(string sql, int sid, SqlConnection con)
        {
            var c = new SqlCommand(sql, con);
            c.Parameters.AddWithValue("@sid", sid);
            return c;
        }

        private static void Log(string ctx, Exception ex) =>
            System.Diagnostics.Debug.WriteLine($"[Dashboard.{ctx}] {ex.Message}");
    }
}