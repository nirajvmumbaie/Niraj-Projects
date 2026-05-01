using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TutorConnect
{
    public partial class StudentBookings : Page
    {
        protected string AutoOpenModal { get; private set; } = "false";
        protected decimal TutorPricePerHour { get; private set; } = 0;

        private string ConnStr =>
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        private int StudentId
        {
            get
            {
                return Session["StudentId"] != null
                    ? Convert.ToInt32(Session["StudentId"]) : 0;
            }
        }

        private string ActiveFilter
        {
            get { return ViewState["Filter"]?.ToString() ?? "All"; }
            set { ViewState["Filter"] = value; }
        }

        // ════════════════════════════════════════════
        //  PAGE LOAD
        // ════════════════════════════════════════════
        protected void Page_Load(object sender, EventArgs e)
        {
            if (StudentId == 0)
            {
                Response.Redirect("StudentLogin.aspx?returnUrl=StudentBookings.aspx");
                return;
            }

            ltlAvatarInitial.Text = GetStudentInitial();

            if (!IsPostBack)
            {
                string param = Request.QueryString["TutorId"];
                if (!string.IsNullOrEmpty(param) && int.TryParse(param, out int tid))
                {
                    hfTutorId.Value = tid.ToString();
                    LoadTutorInfo(tid);
                    AutoOpenModal = "true";
                }

                LoadBookings("All");
            }
        }

        // ════════════════════════════════════════════
        //  LOAD TUTOR INFO
        // ════════════════════════════════════════════
        private void LoadTutorInfo(int tutorId)
        {
            const string sql = @"
                SELECT FullName, PricePerHour
                FROM   Tutors
                WHERE  TutorId = @TutorId";

            using (var con = new SqlConnection(ConnStr))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@TutorId", tutorId);
                con.Open();
                using (var dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        string name = dr["FullName"].ToString();
                        TutorPricePerHour = dr["PricePerHour"] != DBNull.Value
                                              ? Convert.ToDecimal(dr["PricePerHour"]) : 0;
                        ltlTutorName.Text = name;
                        ltlTutorInitial.Text = name.Length > 0
                                              ? name[0].ToString().ToUpper() : "T";
                        pnlTutorInfo.Visible = true;
                    }
                }
            }
        }

        // ════════════════════════════════════════════
        //  LOAD BOOKINGS
        // ════════════════════════════════════════════
        private void LoadBookings(string filter)
        {
            ActiveFilter = filter;

            var sb = new StringBuilder(@"
                SELECT
                    b.BookingId,
                    b.StudentId,
                    b.TutorId,
                    b.Subject,
                    b.SessionDate,
                    CONVERT(varchar(8), b.SessionStartTime, 108) AS SessionStartTime,
                    b.SessionDurationMinutes,
                    b.PricePerHour,
                    b.TotalAmount,
                    b.Status,
                    b.CreatedAt,
                    b.UpdatedAt,
                    b.Message,
                    t.FullName        AS TutorName,
                    s.MeetingLink,
                    s.MeetingPlatform
                FROM   Bookings  b
                INNER  JOIN Tutors   t ON t.TutorId  = b.TutorId
                LEFT   JOIN Sessions s ON s.BookingId = b.BookingId
                WHERE  b.StudentId = @StudentId");

            if (filter != "All")
                sb.Append(" AND b.Status = @Status");

            sb.Append(" ORDER BY b.CreatedAt DESC");

            using (var con = new SqlConnection(ConnStr))
            using (var cmd = new SqlCommand(sb.ToString(), con))
            {
                cmd.Parameters.AddWithValue("@StudentId", StudentId);
                if (filter != "All")
                    cmd.Parameters.AddWithValue("@Status", filter);

                con.Open();
                var dt = new DataTable();
                dt.Load(cmd.ExecuteReader());

                ltlBookingCount.Text = dt.Rows.Count.ToString();

                if (dt.Rows.Count == 0)
                {
                    pnlEmpty.Visible = true;
                    rptBookings.Visible = false;
                }
                else
                {
                    pnlEmpty.Visible = false;
                    rptBookings.Visible = true;
                    rptBookings.DataSource = dt;
                    rptBookings.DataBind();
                }
            }

            SetActiveTab(filter);
        }

        private void SetActiveTab(string filter)
        {
            string on = "shrink-0 px-4 py-2 rounded-full text-sm font-medium bg-primary text-white shadow";
            string off = "shrink-0 px-4 py-2 rounded-full text-sm font-medium bg-white text-gray-600 border border-gray-200";

            btnTabAll.CssClass = filter == "All" ? on : off;
            btnTabPending.CssClass = filter == "Pending" ? on : off;
            btnTabAccepted.CssClass = filter == "Accepted" ? on : off;
            btnTabCompleted.CssClass = filter == "Completed" ? on : off;
            btnTabRejected.CssClass = filter == "Rejected" ? on : off;
        }

        // ════════════════════════════════════════════
        //  FILTER TAB
        // ════════════════════════════════════════════
        protected void FilterTab_Command(object sender, CommandEventArgs e)
        {
            LoadBookings(e.CommandArgument.ToString());
        }

        // ════════════════════════════════════════════
        //  SEND BOOKING REQUEST
        // ════════════════════════════════════════════
        protected void btnSendRequest_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            if (!int.TryParse(hfTutorId.Value, out int tutorId) || tutorId == 0)
            {
                ShowMessage("error", "Invalid tutor. Please go back and select a tutor.");
                return;
            }

            string subject = txtSubject.Text.Trim();
            string message = txtMessage.Text.Trim();
            int duration = Convert.ToInt32(ddlDuration.SelectedValue);

            if (!DateTime.TryParse(txtSessionDate.Text, out DateTime sessionDate))
            {
                ShowMessage("error", "Invalid date selected.");
                return;
            }

            if (!TimeSpan.TryParse(txtStartTime.Text, out TimeSpan startTime))
            {
                ShowMessage("error", "Invalid start time selected.");
                return;
            }

            if (sessionDate.Date < DateTime.Today)
            {
                ShowMessage("error", "Session date cannot be in the past.");
                return;
            }

            if (HasPendingBooking(tutorId, sessionDate, startTime))
            {
                ShowMessage("warning",
                    "You already have an active request with this tutor at the same date and time.");
                AutoOpenModal = "true";
                return;
            }

            // TotalAmount is a computed column in SQL Server — do NOT insert it
            const string sql = @"
                INSERT INTO Bookings
                    (StudentId, TutorId, Subject, SessionDate, SessionStartTime,
                     SessionDurationMinutes, PricePerHour,
                     Status, CreatedAt, UpdatedAt, Message)
                VALUES
                    (@StudentId, @TutorId, @Subject, @SessionDate, @SessionStartTime,
                     @Duration, @PricePerHour,
                     'Pending', GETDATE(), GETDATE(), @Message)";

            try
            {
                using (var con = new SqlConnection(ConnStr))
                using (var cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@StudentId", StudentId);
                    cmd.Parameters.AddWithValue("@TutorId", tutorId);
                    cmd.Parameters.AddWithValue("@Subject", subject);
                    cmd.Parameters.AddWithValue("@SessionDate", sessionDate);
                    cmd.Parameters.AddWithValue("@SessionStartTime", startTime);
                    cmd.Parameters.AddWithValue("@Duration", duration);
                    cmd.Parameters.AddWithValue("@PricePerHour", GetTutorPricePerHour(tutorId));
                    cmd.Parameters.AddWithValue("@Message",
                        string.IsNullOrEmpty(message) ? (object)DBNull.Value : message);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                txtSubject.Text = string.Empty;
                txtSessionDate.Text = string.Empty;
                txtStartTime.Text = string.Empty;
                txtMessage.Text = string.Empty;
                ddlDuration.SelectedIndex = 2;

                ShowMessage("success",
                    "Booking request sent! The tutor will review and respond shortly.");
                LoadBookings("Pending");
            }
            catch (Exception ex)
            {
                ShowMessage("error", "Something went wrong: " + ex.Message);
                AutoOpenModal = "true";
            }
        }

        // ════════════════════════════════════════════
        //  REPEATER COMMANDS
        // ════════════════════════════════════════════
        protected void rptBookings_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int bookingId = Convert.ToInt32(e.CommandArgument);

            switch (e.CommandName)
            {
                case "Cancel": CancelBooking(bookingId); break;
                case "Details": ShowBookingDetail(bookingId); break;
            }
        }

        private void CancelBooking(int bookingId)
        {
            const string sql = @"
                UPDATE Bookings
                SET    Status = 'Cancelled', UpdatedAt = GETDATE()
                WHERE  BookingId = @BookingId
                  AND  StudentId = @StudentId
                  AND  Status    = 'Pending'";

            using (var con = new SqlConnection(ConnStr))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@BookingId", bookingId);
                cmd.Parameters.AddWithValue("@StudentId", StudentId);
                con.Open();
                int rows = cmd.ExecuteNonQuery();
                ShowMessage(rows > 0 ? "success" : "error",
                    rows > 0
                        ? "Booking cancelled successfully."
                        : "Could not cancel — only Pending bookings can be cancelled.");
            }
            LoadBookings(ActiveFilter);
        }

        private void ShowBookingDetail(int bookingId)
        {
            const string sql = @"
                SELECT
                    b.BookingId, b.Subject, b.SessionDate,
                    CONVERT(varchar(8), b.SessionStartTime, 108) AS SessionStartTime,
                    b.SessionDurationMinutes, b.PricePerHour, b.TotalAmount,
                    b.Status, b.CreatedAt, b.Message,
                    t.FullName AS TutorName,
                    s.MeetingLink, s.MeetingPlatform
                FROM   Bookings  b
                INNER  JOIN Tutors   t ON t.TutorId  = b.TutorId
                LEFT   JOIN Sessions s ON s.BookingId = b.BookingId
                WHERE  b.BookingId = @BookingId AND b.StudentId = @StudentId";

            using (var con = new SqlConnection(ConnStr))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@BookingId", bookingId);
                cmd.Parameters.AddWithValue("@StudentId", StudentId);
                con.Open();
                using (var dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        ltlDetailContent.Text = BuildDetailHtml(dr);
                        pnlDetail.Visible = true;
                    }
                }
            }
            LoadBookings(ActiveFilter);
        }

        private string BuildDetailHtml(SqlDataReader dr)
        {
            string status = dr["Status"].ToString();
            string badge = GetBadgeClass(status);
            var sb = new StringBuilder();

            sb.Append($@"
            <div class='space-y-3'>
                <div class='flex items-center justify-between'>
                    <span class='text-base font-semibold text-gray-800'>{dr["Subject"]}</span>
                    <span class='{badge} text-xs font-semibold px-3 py-1 rounded-full'>{status}</span>
                </div>
                <p class='text-xs text-gray-500'>
                    Tutor: <span class='font-medium text-gray-700'>{dr["TutorName"]}</span>
                </p>
                <div class='border-t border-gray-100 pt-3 grid grid-cols-2 gap-3 text-sm'>
                    <div>
                        <p class='text-xs text-gray-400 mb-0.5'>Date</p>
                        <p class='font-medium text-gray-700'>{Convert.ToDateTime(dr["SessionDate"]):MMM dd, yyyy}</p>
                    </div>
                    <div>
                        <p class='text-xs text-gray-400 mb-0.5'>Start Time</p>
                        <p class='font-medium text-gray-700'>{dr["SessionStartTime"]}</p>
                    </div>
                    <div>
                        <p class='text-xs text-gray-400 mb-0.5'>Duration</p>
                        <p class='font-medium text-gray-700'>{dr["SessionDurationMinutes"]} mins</p>
                    </div>
                    <div>
                        <p class='text-xs text-gray-400 mb-0.5'>Total</p>
                        <p class='font-medium text-gray-700'>${Convert.ToDecimal(dr["TotalAmount"]):F2}</p>
                    </div>
                </div>");

            if (dr["Message"] != DBNull.Value && dr["Message"].ToString() != "")
            {
                sb.Append($@"
                <div class='bg-gray-50 border border-gray-100 rounded-xl px-4 py-3'>
                    <p class='text-xs text-gray-400 mb-1'>Your message</p>
                    <p class='text-sm text-gray-700 italic'>&#8220;{dr["Message"]}&#8221;</p>
                </div>");
            }

            if (dr["MeetingLink"] != DBNull.Value && dr["MeetingLink"].ToString() != "")
            {
                sb.Append($@"
                <a href='{dr["MeetingLink"]}' target='_blank'
                   class='flex items-center gap-2 bg-green-50 border border-green-200
                          text-green-700 text-sm font-medium px-4 py-3 rounded-xl
                          hover:bg-green-100 transition-colors'>
                    Join on {dr["MeetingPlatform"]} &#8594;
                </a>");
            }

            sb.Append($@"
                <p class='text-xs text-gray-400 text-center pt-1'>
                    Requested on {Convert.ToDateTime(dr["CreatedAt"]):MMM dd, yyyy}
                </p>
            </div>");

            return sb.ToString();
        }

        protected void btnCloseDetail_Click(object sender, EventArgs e)
        {
            pnlDetail.Visible = false;
            LoadBookings(ActiveFilter);
        }

        // ════════════════════════════════════════════
        //  PRIVATE HELPERS
        // ════════════════════════════════════════════
        private bool HasPendingBooking(int tutorId, DateTime date, TimeSpan startTime)
        {
            const string sql = @"
                SELECT COUNT(1) FROM Bookings
                WHERE  StudentId        = @StudentId
                  AND  TutorId          = @TutorId
                  AND  SessionDate      = @Date
                  AND  SessionStartTime = @StartTime
                  AND  Status IN ('Pending','Accepted')";

            using (var con = new SqlConnection(ConnStr))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@StudentId", StudentId);
                cmd.Parameters.AddWithValue("@TutorId", tutorId);
                cmd.Parameters.AddWithValue("@Date", date);
                cmd.Parameters.AddWithValue("@StartTime", startTime);
                con.Open();
                return Convert.ToInt32(cmd.ExecuteScalar()) > 0;
            }
        }

        private decimal GetTutorPricePerHour(int tutorId)
        {
            const string sql = "SELECT PricePerHour FROM Tutors WHERE TutorId = @TutorId";
            using (var con = new SqlConnection(ConnStr))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@TutorId", tutorId);
                con.Open();
                var val = cmd.ExecuteScalar();
                return (val != null && val != DBNull.Value) ? Convert.ToDecimal(val) : 0;
            }
        }

        private string GetStudentInitial()
        {
            if (Session["StudentName"] != null)
            {
                string n = Session["StudentName"].ToString();
                return n.Length > 0 ? n[0].ToString().ToUpper() : "S";
            }
            return "S";
        }

        private void ShowMessage(string type, string text)
        {
            pnlMessage.Visible = true;
            string cls, icon;
            switch (type)
            {
                case "success":
                    cls = "bg-green-50 border border-green-200 text-green-700";
                    icon = "&#10003;"; break;
                case "warning":
                    cls = "bg-yellow-50 border border-yellow-200 text-yellow-700";
                    icon = "&#9888;"; break;
                default:
                    cls = "bg-red-50 border border-red-100 text-red-700";
                    icon = "&#10005;"; break;
            }
            ltlMessage.Text = $@"
                <div class='{cls} flex items-center gap-2 px-4 py-3 rounded-xl text-sm font-medium'>
                    <span>{icon}</span><span>{text}</span>
                </div>";
        }

        protected string GetBadgeClass(string status)
        {
            switch (status?.ToLower())
            {
                case "pending": return "badge-pending";
                case "accepted": return "badge-accepted";
                case "completed": return "badge-completed";
                case "rejected": return "badge-rejected";
                default: return "badge-cancelled";
            }
        }
    }
}