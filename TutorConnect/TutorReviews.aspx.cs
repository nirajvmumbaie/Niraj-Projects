using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace TutorApp
{
    public partial class TutorReviews : Page
    {
        private string CS => ConfigurationManager.ConnectionStrings["DB"].ConnectionString;
        private int TutorId => Convert.ToInt32(Session["TutorId"] ?? 0);

        // ══════════════════════════════════════════════════════════════════
        //  PAGE LOAD
        // ══════════════════════════════════════════════════════════════════
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["TutorId"] == null)
            {
                Response.Redirect("TutorLogin.aspx", true);
                return;
            }

            if (!IsPostBack)
            {
                lblW.Text = Session["TutorName"] != null
                            ? Session["TutorName"].ToString()
                            : "Tutor";
                LoadReviews();
                LoadStats();
                LoadBreakdown();
            }
        }

        // ══════════════════════════════════════════════════════════════════
        //  LOAD REVIEWS
        // ══════════════════════════════════════════════════════════════════
        private void LoadReviews()
        {
            string sql = @"
                SELECT r.ReviewId,
                       r.BookingId,
                       r.Rating,
                       ISNULL(r.ReviewText, '')                        AS ReviewText,
                       r.CreatedAt,
                       ISNULL(r.TutorReply, '')                        AS TutorReply,
                       ISNULL(CONVERT(NVARCHAR(30), r.UpdatedAt,
                              120), '')                                AS UpdatedAtStr,
                       ISNULL(r.IsVerified, 0)                        AS IsVerified,
                       ISNULL(s.FullName,  'Student')                  AS StudentName,
                       ISNULL(b.Subject,   'N/A')                      AS Subject
                FROM   [DB].[dbo].[Reviews]  r
                JOIN   [DB].[dbo].[Bookings] b ON b.BookingId = r.BookingId
                JOIN   [DB].[dbo].[Students] s ON s.StudentId = r.StudentId
                WHERE  r.TutorId = @TId
                ORDER  BY r.CreatedAt DESC";

            DataTable dt = GetDT(sql, "@TId", TutorId);
            pnlNoReviews.Visible = dt.Rows.Count == 0;
            rptReviews.DataSource = dt;
            rptReviews.DataBind();
        }

        // ══════════════════════════════════════════════════════════════════
        //  LOAD STATS
        // ══════════════════════════════════════════════════════════════════
        private void LoadStats()
        {
            string sql = @"
                SELECT COUNT(*)                                              AS Total,
                       ISNULL(AVG(CAST(Rating AS DECIMAL(3,1))), 0)         AS Avg,
                       SUM(CASE WHEN TutorReply IS NOT NULL
                                 AND TutorReply <> '' THEN 1 ELSE 0 END)    AS Replied,
                       SUM(CASE WHEN TutorReply IS NULL
                                  OR TutorReply  = '' THEN 1 ELSE 0 END)    AS Pending
                FROM   [DB].[dbo].[Reviews]
                WHERE  TutorId = @TId";

            using (var cn = new SqlConnection(CS))
            using (var cm = new SqlCommand(sql, cn))
            {
                cm.Parameters.AddWithValue("@TId", TutorId);
                cn.Open();
                using (var dr = cm.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        int total = dr["Total"] == DBNull.Value ? 0 : Convert.ToInt32(dr["Total"]);
                        decimal avg = dr["Avg"] == DBNull.Value ? 0 : Convert.ToDecimal(dr["Avg"]);
                        int replied = dr["Replied"] == DBNull.Value ? 0 : Convert.ToInt32(dr["Replied"]);
                        int pending = dr["Pending"] == DBNull.Value ? 0 : Convert.ToInt32(dr["Pending"]);

                        lblAvgRating.Text = avg.ToString("0.0");
                        lblTotalReviews.Text = total.ToString();
                        lblReplied.Text = replied.ToString();
                        lblPending.Text = pending.ToString();
                        lblOverallScore.Text = avg.ToString("0.0");
                        lblTotalCount.Text = total.ToString();

                        int rate = total > 0
                                   ? (int)Math.Round((double)replied / total * 100)
                                   : 0;
                        lblResponseRate.Text = rate.ToString();
                        lblRateBar.Style["width"] = rate + "%";
                    }
                }
            }
        }

        // ══════════════════════════════════════════════════════════════════
        //  LOAD RATING BREAKDOWN (5 → 1)
        // ══════════════════════════════════════════════════════════════════
        private void LoadBreakdown()
        {
            // Total count
            int total = 0;
            string sqlTotal = "SELECT COUNT(*) FROM [DB].[dbo].[Reviews] WHERE TutorId = @TId";
            using (var cn = new SqlConnection(CS))
            using (var cm = new SqlCommand(sqlTotal, cn))
            {
                cm.Parameters.AddWithValue("@TId", TutorId);
                cn.Open();
                object result = cm.ExecuteScalar();
                total = (result == null || result == DBNull.Value)
                        ? 0 : Convert.ToInt32(result);
            }

            // Per-star counts
            var counts = new int[6]; // index 1–5
            string sqlBreak = @"
                SELECT Rating AS Star,
                       COUNT(*) AS Cnt
                FROM   [DB].[dbo].[Reviews]
                WHERE  TutorId = @TId
                GROUP  BY Rating";

            using (var cn = new SqlConnection(CS))
            using (var cm = new SqlCommand(sqlBreak, cn))
            {
                cm.Parameters.AddWithValue("@TId", TutorId);
                cn.Open();
                using (var dr = cm.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        int star = dr["Star"] == DBNull.Value ? 0 : Convert.ToInt32(dr["Star"]);
                        int cnt = dr["Cnt"] == DBNull.Value ? 0 : Convert.ToInt32(dr["Cnt"]);
                        if (star >= 1 && star <= 5)
                            counts[star] = cnt;
                    }
                }
            }

            // Build DataTable 5 → 1
            var dt = new DataTable();
            dt.Columns.Add("Star");
            dt.Columns.Add("Cnt");
            dt.Columns.Add("Pct");

            for (int i = 5; i >= 1; i--)
            {
                int cnt = counts[i];
                double pct = total > 0
                             ? Math.Round((double)cnt / total * 100)
                             : 0;
                dt.Rows.Add(i.ToString(), cnt.ToString(), pct.ToString("0"));
            }

            rptBreakdown.DataSource = dt;
            rptBreakdown.DataBind();
        }

        // ══════════════════════════════════════════════════════════════════
        //  REPEATER: REVIEWS — ItemDataBound
        // ══════════════════════════════════════════════════════════════════
        protected void rptReviews_Bound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item &&
                e.Item.ItemType != ListItemType.AlternatingItem) return;

            var row = (DataRowView)e.Item.DataItem;
            int rating = row["Rating"] == DBNull.Value
                         ? 0 : Convert.ToInt32(row["Rating"]);

            // Stars
            var lblStars = (Label)e.Item.FindControl("lblStars");
            lblStars.Text = BuildStars(rating);

            // Rating number
            var lblNum = (Label)e.Item.FindControl("lblRatingNum");
            lblNum.Text = rating.ToString();

            // Verified badge — safe bool read
            bool isVerified = false;
            if (row["IsVerified"] != DBNull.Value)
            {
                object v = row["IsVerified"];
                if (v is bool)
                    isVerified = (bool)v;
                else
                    isVerified = Convert.ToInt32(v) == 1;
            }
            var pnlVerified = (Panel)e.Item.FindControl("pnlVerified");
            pnlVerified.Visible = isVerified;

            // Reply text — safe read
            string replyText = row["TutorReply"] == DBNull.Value
                               ? string.Empty
                               : row["TutorReply"].ToString().Trim();
            bool hasReply = !string.IsNullOrEmpty(replyText);

            // Replied badge
            var pnlRepliedBadge = (Panel)e.Item.FindControl("pnlRepliedBadge");
            pnlRepliedBadge.Visible = hasReply;

            // Reply button
            var pnlReplyBtn = (Panel)e.Item.FindControl("pnlReplyBtn");
            pnlReplyBtn.Visible = !hasReply;

            // Existing reply panel
            var pnlExistingReply = (Panel)e.Item.FindControl("pnlExistingReply");
            pnlExistingReply.Visible = hasReply;

            if (hasReply)
            {
                var lblRT = (Label)e.Item.FindControl("lblReplyText");
                var lblRD = (Label)e.Item.FindControl("lblReplyDate");

                lblRT.Text = replyText;

                // Safe date read from pre-cast string column
                string updStr = row["UpdatedAtStr"] == DBNull.Value
                                ? string.Empty
                                : row["UpdatedAtStr"].ToString();
                DateTime updDt;
                lblRD.Text = DateTime.TryParse(updStr, out updDt)
                             ? updDt.ToString("MMM dd, yyyy")
                             : string.Empty;

                // Wire Edit button with JS
                var lbEdit = (LinkButton)e.Item.FindControl("lbEditReply");
                if (lbEdit != null)
                {
                    lbEdit.OnClientClick = string.Format(
                        "openEditModal('{0}','{1}','{2}',{3},'{4}'); return false;",
                        row["ReviewId"],
                        SafeJs(replyText),
                        SafeJs(row["StudentName"].ToString()),
                        rating,
                        SafeJs(row["ReviewText"].ToString()));
                }
            }

            // Wire Reply button with JS
            var lbReply = (LinkButton)e.Item.FindControl("lbReply");
            if (lbReply != null)
            {
                lbReply.OnClientClick = string.Format(
                    "openReplyModal('{0}','{1}',{2},'{3}'); return false;",
                    row["ReviewId"],
                    SafeJs(row["StudentName"].ToString()),
                    rating,
                    SafeJs(row["ReviewText"].ToString()));
            }
        }

        // ══════════════════════════════════════════════════════════════════
        //  REPEATER: BREAKDOWN — ItemDataBound
        // ══════════════════════════════════════════════════════════════════
        protected void rptBreakdown_Bound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item &&
                e.Item.ItemType != ListItemType.AlternatingItem) return;

            var row = (DataRowView)e.Item.DataItem;
            string pct = row["Pct"] == DBNull.Value ? "0" : row["Pct"].ToString();
            string cnt = row["Cnt"] == DBNull.Value ? "0" : row["Cnt"].ToString();

            var lblBar = (Label)e.Item.FindControl("lblBar");
            var lblBarCount = (Label)e.Item.FindControl("lblBarCount");

            lblBar.Style["width"] = pct + "%";
            lblBar.Style["min-width"] = "4px";
            lblBarCount.Text = cnt;
        }

        // ══════════════════════════════════════════════════════════════════
        //  REPEATER COMMAND (modal opened via JS)
        // ══════════════════════════════════════════════════════════════════
        protected void rptReviews_Command(object sender, RepeaterCommandEventArgs e)
        {
            // All modal opening handled via JS OnClientClick — no postback needed
        }

        // ══════════════════════════════════════════════════════════════════
        //  SUBMIT REPLY
        // ══════════════════════════════════════════════════════════════════
        protected void btnSubmitReply_Click(object sender, EventArgs e)
        {
            pnlReplyErr.Visible = false;

            string replyText = hdnReplyText.Value == null
                               ? string.Empty
                               : hdnReplyText.Value.Trim();

            if (replyText.Length < 10)
            {
                lblReplyErr.Text = "Reply must be at least 10 characters.";
                pnlReplyErr.Visible = true;
                ReopenModal();
                return;
            }

            int reviewId;
            if (!int.TryParse(hdnReviewId.Value, out reviewId) || reviewId <= 0)
            {
                lblReplyErr.Text = "Invalid review. Please try again.";
                pnlReplyErr.Visible = true;
                ReopenModal();
                return;
            }

            // Ownership check
            string checkSql = @"
                SELECT COUNT(*)
                FROM   [DB].[dbo].[Reviews]
                WHERE  ReviewId = @RId
                  AND  TutorId  = @TId";

            using (var cn = new SqlConnection(CS))
            using (var cm = new SqlCommand(checkSql, cn))
            {
                cm.Parameters.AddWithValue("@RId", reviewId);
                cm.Parameters.AddWithValue("@TId", TutorId);
                cn.Open();
                object result = cm.ExecuteScalar();
                int count = (result == null || result == DBNull.Value)
                                ? 0 : Convert.ToInt32(result);
                if (count == 0)
                {
                    lblReplyErr.Text = "Review not found or access denied.";
                    pnlReplyErr.Visible = true;
                    ReopenModal();
                    return;
                }
            }

            try
            {
                string sql = @"
                    UPDATE [DB].[dbo].[Reviews]
                    SET    TutorReply = @Reply,
                           UpdatedAt  = GETDATE()
                    WHERE  ReviewId   = @RId
                      AND  TutorId    = @TId";

                using (var cn = new SqlConnection(CS))
                using (var cm = new SqlCommand(sql, cn))
                {
                    cm.Parameters.AddWithValue("@Reply", replyText);
                    cm.Parameters.AddWithValue("@RId", reviewId);
                    cm.Parameters.AddWithValue("@TId", TutorId);
                    cn.Open();
                    cm.ExecuteNonQuery();
                }

                // Close modal + show toast
                ScriptManager.RegisterStartupScript(this, GetType(), "closeOK",
                    "closeModal(); shT('Reply posted successfully!','ok');", true);

                hdnReviewId.Value = string.Empty;
                hdnReplyText.Value = string.Empty;

                LoadReviews();
                LoadStats();
                LoadBreakdown();
            }
            catch (Exception ex)
            {
                lblReplyErr.Text = "Error saving reply: " + ex.Message;
                pnlReplyErr.Visible = true;
                ReopenModal();
            }
        }

        // ══════════════════════════════════════════════════════════════════
        //  REOPEN MODAL on postback error
        // ══════════════════════════════════════════════════════════════════
        private void ReopenModal()
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "reopenModal",
                "document.getElementById('replyModal').style.display='flex';", true);
        }

        // ══════════════════════════════════════════════════════════════════
        //  HELPERS
        // ══════════════════════════════════════════════════════════════════
        private DataTable GetDT(string sql, string param, object val)
        {
            var dt = new DataTable();
            using (var cn = new SqlConnection(CS))
            using (var cm = new SqlCommand(sql, cn))
            {
                cm.Parameters.AddWithValue(param, val);
                cn.Open();
                dt.Load(cm.ExecuteReader());
            }
            return dt;
        }

        private string BuildStars(int rating)
        {
            var sb = new StringBuilder();
            for (int i = 1; i <= 5; i++)
                sb.Append(i <= rating
                    ? "<span class='star-f'>★</span>"
                    : "<span class='star-e'>★</span>");
            return sb.ToString();
        }

        private string SafeJs(string input)
        {
            if (string.IsNullOrEmpty(input)) return string.Empty;
            return input.Replace("\\", "\\\\")
                        .Replace("'", "\\'")
                        .Replace("\r", " ")
                        .Replace("\n", " ");
        }
    }
}