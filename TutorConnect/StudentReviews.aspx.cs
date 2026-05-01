using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TutorConnect
{
    public partial class StudentReviews : Page
    {
        private string ConnStr =>
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        private int StudentId =>
            Session["StudentId"] != null ? Convert.ToInt32(Session["StudentId"]) : 0;

        private int TutorId =>
            Session["ReviewTutorId"] != null ? Convert.ToInt32(Session["ReviewTutorId"]) : 0;

        private int BookingId =>
            Session["ReviewBookingId"] != null ? Convert.ToInt32(Session["ReviewBookingId"]) : 0;

        // ════════════════════════════════════════════════
        //  PAGE LOAD
        // ════════════════════════════════════════════════
        protected void Page_Load(object sender, EventArgs e)
        {
            if (StudentId == 0)
            {
                Response.Redirect("StudentLogin.aspx?returnUrl=StudentReviews.aspx");
                return;
            }

            ltlInitial.Text = GetStudentInitial();

            if (!IsPostBack)
            {
                // MyRequest.aspx passes ?bookingId=11
                if (int.TryParse(Request.QueryString["bookingId"], out int bookingId) && bookingId > 0)
                {
                    Session["ReviewBookingId"] = bookingId;
                    int tutorId = GetTutorIdFromBooking(bookingId);
                    if (tutorId > 0)
                        Session["ReviewTutorId"] = tutorId;
                }
                else if (int.TryParse(Request.QueryString["TutorId"], out int directTutorId) && directTutorId > 0)
                {
                    Session["ReviewTutorId"] = directTutorId;
                }

                LoadReviews();
            }

            // Always reload — Literals lose value on postback
            if (TutorId > 0)
                LoadTutorInfo(TutorId);
        }

        // ════════════════════════════════════════════════
        //  GET TUTORID FROM BOOKINGID
        // ════════════════════════════════════════════════
        private int GetTutorIdFromBooking(int bookingId)
        {
            const string sql = @"
                SELECT TutorId FROM Bookings
                WHERE  BookingId = @BookingId AND StudentId = @StudentId";

            using (var con = new SqlConnection(ConnStr))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@BookingId", bookingId);
                cmd.Parameters.AddWithValue("@StudentId", StudentId);
                con.Open();
                var result = cmd.ExecuteScalar();
                return result != null ? Convert.ToInt32(result) : 0;
            }
        }

        // ════════════════════════════════════════════════
        //  LOAD TUTOR INFO FROM DB
        // ════════════════════════════════════════════════
        private void LoadTutorInfo(int tutorId)
        {
            const string sql = @"
                SELECT FullName, ISNULL(Subject1, 'General') AS Subject
                FROM   Tutors
                WHERE  TutorId = @TutorId";

            using (var con = new SqlConnection(ConnStr))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@TutorId", tutorId);
                con.Open();
                using (var reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        string name = reader["FullName"].ToString();
                        string subject = reader["Subject"].ToString();

                        ltlTutorInitial.Text = name.Length > 0 ? name[0].ToString().ToUpper() : "T";
                        ltlTutorName.Text = HttpUtility.HtmlEncode(name);
                        ltlTutorSubject.Text = HttpUtility.HtmlEncode(subject);
                    }
                }
            }
        }

        // ════════════════════════════════════════════════
        //  LOAD REVIEWS
        // ════════════════════════════════════════════════
        private void LoadReviews()
        {
            const string sql = @"
                SELECT
                    r.ReviewId,
                    r.BookingId,
                    r.Rating,
                    r.ReviewText,
                    r.CreatedAt,
                    t.FullName                   AS TutorName,
                    ISNULL(t.Subject1,'General') AS Subject
                FROM   Reviews r
                INNER  JOIN Tutors t ON t.TutorId = r.TutorId
                WHERE  r.StudentId = @StudentId
                ORDER  BY r.CreatedAt DESC";

            using (var con = new SqlConnection(ConnStr))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@StudentId", StudentId);
                con.Open();

                var dt = new DataTable();
                dt.Load(cmd.ExecuteReader());

                ltlReviewCount.Text = dt.Rows.Count.ToString();

                if (dt.Rows.Count == 0)
                {
                    pnlEmpty.Visible = true;
                    rptReviews.Visible = false;
                }
                else
                {
                    pnlEmpty.Visible = false;
                    rptReviews.Visible = true;
                    rptReviews.DataSource = dt;
                    rptReviews.DataBind();
                }
            }
        }

        // ════════════════════════════════════════════════
        //  CUSTOM VALIDATOR — RATING
        // ════════════════════════════════════════════════
        protected void cvRating_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = int.TryParse(hfRating.Value, out int r) && r >= 1 && r <= 5;
        }

        // ════════════════════════════════════════════════
        //  SUBMIT REVIEW
        // ════════════════════════════════════════════════
        protected void btnSubmitReview_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            if (TutorId == 0 || BookingId == 0)
            {
                ShowMessage("error", "Tutor information is missing. Please go back and try again.");
                return;
            }

            if (!int.TryParse(hfRating.Value, out int rating) || rating < 1 || rating > 5)
            {
                ShowMessage("error", "Please select a rating between 1 and 5.");
                return;
            }

            string reviewText = txtReview.Text.Trim();
            if (string.IsNullOrEmpty(reviewText))
            {
                ShowMessage("error", "Please write your review.");
                return;
            }

            try
            {
                // Upsert keyed on BookingId — one review per booking
                const string upsertSql = @"
                    IF EXISTS (
                        SELECT 1 FROM Reviews
                        WHERE  BookingId = @BookingId AND StudentId = @StudentId
                    )
                        UPDATE Reviews
                        SET    Rating     = @Rating,
                               ReviewText = @ReviewText,
                               CreatedAt  = GETDATE()
                        WHERE  BookingId = @BookingId AND StudentId = @StudentId
                    ELSE
                        INSERT INTO Reviews (BookingId, TutorId, StudentId, Rating, ReviewText, CreatedAt)
                        VALUES (@BookingId, @TutorId, @StudentId, @Rating, @ReviewText, GETDATE())";

                using (var con = new SqlConnection(ConnStr))
                using (var cmd = new SqlCommand(upsertSql, con))
                {
                    cmd.Parameters.AddWithValue("@BookingId", BookingId);
                    cmd.Parameters.AddWithValue("@TutorId", TutorId);
                    cmd.Parameters.AddWithValue("@StudentId", StudentId);
                    cmd.Parameters.AddWithValue("@Rating", rating);
                    cmd.Parameters.AddWithValue("@ReviewText", reviewText);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                RecalculateTutorRating(TutorId);

                txtReview.Text = string.Empty;
                hfRating.Value = "0";

                ShowMessage("success", "Your review has been submitted successfully!");
            }
            catch (Exception ex)
            {
                ShowMessage("error", "Failed to submit review: " + ex.Message);
            }

            LoadReviews();
        }

        // ════════════════════════════════════════════════
        //  DELETE REVIEW
        // ════════════════════════════════════════════════
        protected void rptReviews_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName != "Delete") return;
            if (!int.TryParse(e.CommandArgument.ToString(), out int reviewId)) return;

            try
            {
                int tutorId = 0;
                const string getTutorSql = @"
                    SELECT TutorId FROM Reviews
                    WHERE  ReviewId = @ReviewId AND StudentId = @StudentId";

                using (var con = new SqlConnection(ConnStr))
                using (var cmd = new SqlCommand(getTutorSql, con))
                {
                    cmd.Parameters.AddWithValue("@ReviewId", reviewId);
                    cmd.Parameters.AddWithValue("@StudentId", StudentId);
                    con.Open();
                    var result = cmd.ExecuteScalar();
                    if (result != null) tutorId = Convert.ToInt32(result);
                }

                const string deleteSql = @"
                    DELETE FROM Reviews
                    WHERE  ReviewId = @ReviewId AND StudentId = @StudentId";

                using (var con = new SqlConnection(ConnStr))
                using (var cmd = new SqlCommand(deleteSql, con))
                {
                    cmd.Parameters.AddWithValue("@ReviewId", reviewId);
                    cmd.Parameters.AddWithValue("@StudentId", StudentId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                if (tutorId > 0)
                    RecalculateTutorRating(tutorId);

                ShowMessage("success", "Review deleted successfully.");
            }
            catch (Exception ex)
            {
                ShowMessage("error", "Failed to delete review: " + ex.Message);
            }

            LoadReviews();
        }

        // ════════════════════════════════════════════════
        //  HELPERS
        // ════════════════════════════════════════════════
        private void RecalculateTutorRating(int tutorId)
        {
            const string sql = @"
                UPDATE Tutors
                SET    Rating = ISNULL(
                                   (SELECT AVG(CAST(Rating AS FLOAT))
                                    FROM   Reviews
                                    WHERE  TutorId = @TutorId), 0)
                WHERE  TutorId = @TutorId";

            using (var con = new SqlConnection(ConnStr))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@TutorId", tutorId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private string GetStudentInitial()
        {
            string name = Session["StudentName"]?.ToString() ?? "";
            return name.Length > 0 ? name[0].ToString().ToUpper() : "S";
        }

        protected string BuildStars(int rating)
        {
            var sb = new StringBuilder();
            for (int i = 1; i <= 5; i++)
            {
                string color = i <= rating ? "color:#F59E0B" : "color:#D1D5DB";
                sb.Append($"<span style='font-size:1.1rem;{color}'>&#9733;</span>");
            }
            return sb.ToString();
        }

        private void ShowMessage(string type, string text)
        {
            pnlMessage.Visible = true;
            string cls, icon;
            switch (type)
            {
                case "success":
                    cls = "bg-green-50 border border-green-200 text-green-700";
                    icon = "&#10003;";
                    break;
                case "warning":
                    cls = "bg-yellow-50 border border-yellow-200 text-yellow-700";
                    icon = "&#9888;";
                    break;
                default:
                    cls = "bg-red-50 border border-red-100 text-red-700";
                    icon = "&#10005;";
                    break;
            }
            ltlMessage.Text = $@"
                <div class='{cls} flex items-center gap-2 px-4 py-3 rounded-xl text-sm font-medium'>
                    <span>{icon}</span>
                    <span>{HttpUtility.HtmlEncode(text)}</span>
                </div>";
        }
    }
}