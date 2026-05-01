using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TutorConnect
{
    public partial class MyReviews : Page
    {
        private static string CS =>
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        private int StudentId
        {
            get
            {
                if (Session["StudentID"] != null &&
                    int.TryParse(Session["StudentID"].ToString(), out int id))
                    return id;
                return 0;
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // Page Load
        // ═══════════════════════════════════════════════════════════════
        protected void Page_Load(object sender, EventArgs e)
        {
            if (StudentId == 0)
            {
                Response.Redirect("StudentLogin.aspx?ReturnUrl=MyReviews.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadStats();
                LoadPendingReviews();
                LoadReviews("newest");
                LoadRatingSummary();
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // 1. Stats
        // ═══════════════════════════════════════════════════════════════
        private void LoadStats()
        {
            const string sql = @"
                SELECT
                    COUNT(*)                                         AS TotalReviews,
                    ISNULL(AVG(CAST(Rating AS DECIMAL(3,1))), 0)    AS AvgRating
                FROM Reviews
                WHERE StudentId = @StudentId";

            const string pendingSql = @"
                SELECT COUNT(*) FROM Bookings b
                WHERE  b.StudentId = @StudentId
                  AND  b.Status    = 'Completed'
                  AND  NOT EXISTS (
                       SELECT 1 FROM Reviews r
                       WHERE  r.BookingId  = b.BookingId
                         AND  r.StudentId  = b.StudentId)";

            using (var con = new SqlConnection(CS))
            {
                con.Open();

                using (var cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@StudentId", StudentId);
                    using (var dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            int total = Convert.ToInt32(dr["TotalReviews"]);
                            decimal avg = Convert.ToDecimal(dr["AvgRating"]);
                            lblTotalReviews.Text = total.ToString();
                            lblAvgRating.Text = total > 0 ? avg.ToString("F1") : "—";
                        }
                    }
                }

                using (var cmd = new SqlCommand(pendingSql, con))
                {
                    cmd.Parameters.AddWithValue("@StudentId", StudentId);
                    int pending = Convert.ToInt32(cmd.ExecuteScalar());
                    lblPending.Text = pending.ToString();
                }
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // 2. Pending Reviews
        // ═══════════════════════════════════════════════════════════════
        private void LoadPendingReviews()
        {
            const string sql = @"
                SELECT TOP 5
                       b.BookingId,
                       b.TutorId,
                       b.Subject,
                       b.SessionDate,
                       t.FullName     AS TutorName,
                       t.ProfileImage
                FROM   Bookings b
                JOIN   Tutors   t ON t.TutorId = b.TutorId
                WHERE  b.StudentId = @StudentId
                  AND  b.Status    = 'Completed'
                  AND  NOT EXISTS (
                       SELECT 1 FROM Reviews r
                       WHERE  r.BookingId = b.BookingId
                         AND  r.StudentId = b.StudentId)
                ORDER  BY b.SessionDate DESC";

            var dt = new DataTable();
            using (var con = new SqlConnection(CS))
            using (var da = new SqlDataAdapter(sql, con))
            {
                da.SelectCommand.Parameters.AddWithValue("@StudentId", StudentId);
                da.Fill(dt);
            }

            AddProfileImageSrc(dt);

            pnlPending.Visible = dt.Rows.Count > 0;
            rptPending.DataSource = dt.Rows.Count > 0 ? (object)dt : null;
            rptPending.DataBind();
        }

        // ═══════════════════════════════════════════════════════════════
        // 3. Load Reviews
        // ═══════════════════════════════════════════════════════════════
        private void LoadReviews(string sort)
        {
            string orderBy;
            switch (sort)
            {
                case "oldest": orderBy = "r.CreatedAt ASC"; break;
                case "rat_hi": orderBy = "r.Rating DESC"; break;
                case "rat_lo": orderBy = "r.Rating ASC"; break;
                default: orderBy = "r.CreatedAt DESC"; break;
            }

            string sql = string.Format(@"
                SELECT  r.ReviewId,
                        r.BookingId,
                        r.TutorId,
                        r.Rating,
                        r.ReviewText,
                        r.CreatedAt,
                        b.Subject,
                        b.SessionDate,
                        t.FullName     AS TutorName,
                        t.ProfileImage
                FROM    Reviews r
                JOIN    Bookings b ON b.BookingId = r.BookingId
                JOIN    Tutors   t ON t.TutorId   = r.TutorId
                WHERE   r.StudentId = @StudentId
                ORDER   BY {0}", orderBy);

            var dt = new DataTable();
            using (var con = new SqlConnection(CS))
            using (var da = new SqlDataAdapter(sql, con))
            {
                da.SelectCommand.Parameters.AddWithValue("@StudentId", StudentId);
                da.Fill(dt);
            }

            AddProfileImageSrc(dt);

            bool hasRows = dt.Rows.Count > 0;
            pnlEmpty.Visible = !hasRows;
            rptReviews.DataSource = hasRows ? (object)dt : null;
            rptReviews.DataBind();
        }

        // ═══════════════════════════════════════════════════════════════
        // 4. Rating Summary
        // ═══════════════════════════════════════════════════════════════
        private void LoadRatingSummary()
        {
            const string sql = @"
                SELECT Rating, COUNT(*) AS Cnt
                FROM   Reviews
                WHERE  StudentId = @StudentId
                GROUP  BY Rating
                ORDER  BY Rating DESC";

            int total = 0;
            int[] counts = new int[6]; // index 1–5

            using (var con = new SqlConnection(CS))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@StudentId", StudentId);
                con.Open();
                using (var dr = cmd.ExecuteReader())
                    while (dr.Read())
                    {
                        int r = Convert.ToInt32(dr["Rating"]);
                        int c = Convert.ToInt32(dr["Cnt"]);
                        if (r >= 1 && r <= 5) { counts[r] = c; total += c; }
                    }
            }

            decimal avg = 0;
            if (total > 0)
            {
                int sum = 0;
                for (int i = 1; i <= 5; i++) sum += i * counts[i];
                avg = Math.Round((decimal)sum / total, 1);
            }

            lblSideAvg.Text = total > 0 ? avg.ToString("F1") : "—";
            lblSideTotal.Text = total + (total == 1 ? " review given" : " reviews given");

            var sb = new System.Text.StringBuilder();
            for (int i = 1; i <= 5; i++)
                sb.AppendFormat("<span class='rat-star {0}'>&#9733;</span>",
                    i <= (int)Math.Round((double)avg) ? "filled" : "");
            litSideStars.Text = sb.ToString();

            var bars = new DataTable();
            bars.Columns.Add("Star", typeof(int));
            bars.Columns.Add("Count", typeof(int));
            bars.Columns.Add("Pct", typeof(int));

            for (int i = 5; i >= 1; i--)
            {
                int pct = total > 0
                    ? (int)Math.Round((double)counts[i] / total * 100) : 0;
                bars.Rows.Add(i, counts[i], pct);
            }

            rptBars.DataSource = bars;
            rptBars.DataBind();
        }

        // ═══════════════════════════════════════════════════════════════
        // 5. Sort Changed
        // ═══════════════════════════════════════════════════════════════
        protected void ddlSort_Changed(object sender, EventArgs e)
        {
            LoadReviews(ddlSort.SelectedValue);
        }

        // ═══════════════════════════════════════════════════════════════
        // 6. Submit / Edit Review
        // ═══════════════════════════════════════════════════════════════
        protected void btnSubmitTrigger_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(hfBookingId.Value, out int bookingId) || bookingId == 0) return;
            if (!int.TryParse(hfTutorId.Value, out int tutorId) || tutorId == 0) return;
            if (!int.TryParse(hfRating.Value, out int rating) ||
                rating < 1 || rating > 5) return;

            string reviewText = hfReviewText.Value.Trim();
            if (reviewText.Length > 500) reviewText = reviewText.Substring(0, 500);

            const string sql = @"
                IF EXISTS (SELECT 1 FROM Reviews
                           WHERE BookingId = @BookingId AND StudentId = @StudentId)
                    UPDATE Reviews
                    SET    Rating     = @Rating,
                           ReviewText = @ReviewText,
                           UpdatedAt  = GETDATE()
                    WHERE  BookingId  = @BookingId
                      AND  StudentId  = @StudentId
                ELSE
                    INSERT INTO Reviews
                        (StudentId, TutorId, BookingId, Rating, ReviewText, CreatedAt)
                    VALUES
                        (@StudentId, @TutorId, @BookingId, @Rating, @ReviewText, GETDATE())";

            try
            {
                using (var con = new SqlConnection(CS))
                using (var cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@StudentId", StudentId);
                    cmd.Parameters.AddWithValue("@TutorId", tutorId);
                    cmd.Parameters.AddWithValue("@BookingId", bookingId);
                    cmd.Parameters.AddWithValue("@Rating", rating);
                    cmd.Parameters.AddWithValue("@ReviewText", reviewText);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                UpdateTutorRating(tutorId);
                Response.Redirect("MyReviews.aspx?saved=1");
            }
            catch
            {
                LoadStats();
                LoadPendingReviews();
                LoadReviews(ddlSort.SelectedValue);
                LoadRatingSummary();
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // 7. Delete Review
        // ═══════════════════════════════════════════════════════════════
        protected void btnDeleteTrigger_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(hfReviewId.Value, out int reviewId) || reviewId == 0) return;

            int tutorId = 0;

            const string getTutor = "SELECT TutorId FROM Reviews WHERE ReviewId = @ReviewId AND StudentId = @StudentId";
            const string deleteSql = "DELETE FROM Reviews WHERE ReviewId = @ReviewId AND StudentId = @StudentId";

            try
            {
                using (var con = new SqlConnection(CS))
                {
                    con.Open();

                    using (var cmd = new SqlCommand(getTutor, con))
                    {
                        cmd.Parameters.AddWithValue("@ReviewId", reviewId);
                        cmd.Parameters.AddWithValue("@StudentId", StudentId);
                        object result = cmd.ExecuteScalar();
                        if (result != null) int.TryParse(result.ToString(), out tutorId);
                    }

                    using (var cmd = new SqlCommand(deleteSql, con))
                    {
                        cmd.Parameters.AddWithValue("@ReviewId", reviewId);
                        cmd.Parameters.AddWithValue("@StudentId", StudentId);
                        cmd.ExecuteNonQuery();
                    }
                }

                if (tutorId > 0) UpdateTutorRating(tutorId);
                Response.Redirect("MyReviews.aspx?deleted=1");
            }
            catch
            {
                LoadStats();
                LoadPendingReviews();
                LoadReviews(ddlSort.SelectedValue);
                LoadRatingSummary();
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // 8. ItemDataBound — Reviews
        // ═══════════════════════════════════════════════════════════════
        protected void rptReviews_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item &&
                e.Item.ItemType != ListItemType.AlternatingItem) return;

            var row = (DataRowView)e.Item.DataItem;

            var litAvatar = (Literal)e.Item.FindControl("litAvatar");
            BuildAvatar(litAvatar, row["TutorName"].ToString(),
                        row["ProfileImageSrc"].ToString());

            var litStars = (Literal)e.Item.FindControl("litStars");
            int rating = Convert.ToInt32(row["Rating"]);
            var sb = new System.Text.StringBuilder();
            for (int i = 1; i <= 5; i++)
                sb.AppendFormat("<span class='star {0}'>&#9733;</span>",
                    i <= rating ? "filled" : "");
            litStars.Text = sb.ToString();
        }

        // ═══════════════════════════════════════════════════════════════
        // 9. ItemDataBound — Pending
        // ═══════════════════════════════════════════════════════════════
        protected void rptPending_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item &&
                e.Item.ItemType != ListItemType.AlternatingItem) return;

            var row = (DataRowView)e.Item.DataItem;
            var lit = (Literal)e.Item.FindControl("litPendingAvatar");
            BuildAvatar(lit, row["TutorName"].ToString(),
                        row["ProfileImageSrc"].ToString());
        }

        // ═══════════════════════════════════════════════════════════════
        // Helpers
        // ═══════════════════════════════════════════════════════════════
        private void AddProfileImageSrc(DataTable dt)
        {
            dt.Columns.Add("ProfileImageSrc", typeof(string));
            string fallback = ResolveUrl("~/Assets/default-tutor.png");

            foreach (DataRow row in dt.Rows)
            {
                try
                {
                    if (row["ProfileImage"] != DBNull.Value)
                    {
                        byte[] b = (byte[])row["ProfileImage"];
                        row["ProfileImageSrc"] = b.Length > 0
                            ? "data:image/jpeg;base64," + Convert.ToBase64String(b)
                            : fallback;
                    }
                    else row["ProfileImageSrc"] = fallback;
                }
                catch { row["ProfileImageSrc"] = fallback; }
            }
        }

        private void BuildAvatar(Literal lit, string name, string imgSrc)
        {
            string fallback = ResolveUrl("~/Assets/default-tutor.png");
            if (imgSrc != fallback)
                lit.Text = string.Format(
                    "<img src=\"{0}\" alt=\"{1}\" class=\"tav\" />",
                    imgSrc, Server.HtmlEncode(name));
            else
                lit.Text = string.Format(
                    "<div class=\"tav-i\">{0}</div>", GetInitials(name));
        }

        private void UpdateTutorRating(int tutorId)
        {
            const string sql = @"
                UPDATE Tutors
                SET    Rating = (
                    SELECT ISNULL(AVG(CAST(Rating AS DECIMAL(3,1))), 0)
                    FROM   Reviews
                    WHERE  TutorId = @TutorId)
                WHERE  TutorId = @TutorId";

            using (var con = new SqlConnection(CS))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@TutorId", tutorId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private string GetInitials(string fullName)
        {
            if (string.IsNullOrWhiteSpace(fullName)) return "T";
            string[] parts = fullName.Trim().Split(' ');
            return parts.Length >= 2
                ? ("" + parts[0][0] + parts[1][0]).ToUpper()
                : ("" + fullName[0]).ToUpper();
        }
    }
}