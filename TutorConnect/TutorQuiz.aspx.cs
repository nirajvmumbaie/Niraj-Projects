using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace TutorConnect
{
    public partial class TutorQuiz : Page
    {
        private string CS => ConfigurationManager.ConnectionStrings["DB"].ConnectionString;
        private int TutorId => Convert.ToInt32(Session["TutorId"] ?? 0);

        // ══════════════════════════════════════════════════════════════════
        //  PAGE LOAD
        // ══════════════════════════════════════════════════════════════════
        protected void Page_Load(object sender, EventArgs e)
        {
            // ── Auth Guard: redirect to login if no session ──
            if (Session["TutorId"] == null)
            {
                Response.Redirect("TutorLogin.aspx", true);
                return;
            }

            if (!IsPostBack)
            {
                LoadQuizDropdown();
                LoadLeaderboard(GetSafeSort(string.Empty));
                LoadStats();
                LoadScoreRanges();
                LoadQuizStats();
            }
        }

        // ══════════════════════════════════════════════════════════════════
        //  LOAD QUIZ DROPDOWN — Only quizzes created by this tutor
        // ══════════════════════════════════════════════════════════════════
        private void LoadQuizDropdown()
        {
            string sql = @"
                SELECT QuizId, Title
                FROM   [DB].[dbo].[Quizzes]
                WHERE  CreatedBy = @TutorId
                ORDER  BY CreatedDate DESC";

            using (var cn = new SqlConnection(CS))
            using (var cm = new SqlCommand(sql, cn))
            {
                cm.Parameters.AddWithValue("@TutorId", TutorId);
                cn.Open();
                var dt = new DataTable();
                dt.Load(cm.ExecuteReader());

                ddlQuiz.DataSource = dt;
                ddlQuiz.DataTextField = "Title";
                ddlQuiz.DataValueField = "QuizId";
                ddlQuiz.DataBind();
                ddlQuiz.Items.Insert(0, new ListItem("All My Quizzes", "0"));
            }
        }

        // ══════════════════════════════════════════════════════════════════
        //  LOAD LEADERBOARD — Best score per student, tutor's quizzes only
        // ══════════════════════════════════════════════════════════════════
        private void LoadLeaderboard(string orderBy)
        {
            string quizWhere = ddlQuiz.SelectedValue != "0"
                               ? "AND qa.QuizId = @QuizId"
                               : string.Empty;

            string sql = string.Format(@"
                WITH BestScores AS (
                    SELECT qa.StudentId,
                           qa.QuizId,
                           MAX(qa.Marks)                          AS Marks,
                           MIN(qa.TimeTakenMinutes)               AS TimeTakenMinutes,
                           MAX(qa.CompletionDate)                 AS CompletionDate,
                           MAX(CAST(qa.IsWithinTimeLimit AS INT)) AS IsWithinTimeLimit
                    FROM   [DB].[dbo].[QuizAttempts] qa
                    JOIN   [DB].[dbo].[Quizzes] q ON q.QuizId = qa.QuizId
                    WHERE  q.CreatedBy = @TutorId {0}
                    GROUP  BY qa.StudentId, qa.QuizId
                )
                SELECT ROW_NUMBER() OVER (ORDER BY {1})  AS RankPosition,
                       ISNULL(s.FullName, 'Unknown')     AS FullName,
                       ISNULL(q.Title,   'N/A')          AS QuizTitle,
                       ISNULL(bs.Marks, 0)               AS Marks,
                       ISNULL(bs.TimeTakenMinutes, 0)    AS TimeTakenMinutes,
                       bs.CompletionDate,
                       ISNULL(bs.IsWithinTimeLimit, 0)   AS IsWithinTimeLimit
                FROM   BestScores bs
                JOIN   [DB].[dbo].[Students] s ON s.StudentId = bs.StudentId
                JOIN   [DB].[dbo].[Quizzes]  q ON q.QuizId    = bs.QuizId
                ORDER  BY {1}", quizWhere, orderBy);

            using (var cn = new SqlConnection(CS))
            using (var cm = new SqlCommand(sql, cn))
            {
                cm.Parameters.AddWithValue("@TutorId", TutorId);

                if (ddlQuiz.SelectedValue != "0")
                    cm.Parameters.AddWithValue("@QuizId",
                        Convert.ToInt32(ddlQuiz.SelectedValue));

                cn.Open();
                var dt = new DataTable();
                dt.Load(cm.ExecuteReader());

                pnlEmpty.Visible = dt.Rows.Count == 0;
                pnlPodium.Visible = dt.Rows.Count > 0;
                gvLeaderboard.DataSource = dt;
                gvLeaderboard.DataBind();

                int maxMarks = 100;
                if (dt.Rows.Count > 0 && dt.Rows[0]["Marks"] != DBNull.Value)
                {
                    int top = Convert.ToInt32(dt.Rows[0]["Marks"]);
                    if (top > 0) maxMarks = top;
                }
                ViewState["MaxMarks"] = maxMarks;
            }
        }

        // ══════════════════════════════════════════════════════════════════
        //  LOAD STATS — Tutor's quizzes only
        // ══════════════════════════════════════════════════════════════════
        private void LoadStats()
        {
            string quizWhere = ddlQuiz.SelectedValue != "0"
                               ? "AND qa.QuizId = @QuizId"
                               : string.Empty;

            string sql = string.Format(@"
                SELECT COUNT(DISTINCT qa.StudentId)                      AS Students,
                       COUNT(*)                                          AS Attempts,
                       ISNULL(AVG(CAST(qa.Marks AS DECIMAL(6,1))), 0)   AS AvgScore,
                       ISNULL(MAX(qa.Marks), 0)                          AS TopScore
                FROM   [DB].[dbo].[QuizAttempts] qa
                JOIN   [DB].[dbo].[Quizzes] q ON q.QuizId = qa.QuizId
                WHERE  q.CreatedBy = @TutorId {0}", quizWhere);

            using (var cn = new SqlConnection(CS))
            using (var cm = new SqlCommand(sql, cn))
            {
                cm.Parameters.AddWithValue("@TutorId", TutorId);

                if (ddlQuiz.SelectedValue != "0")
                    cm.Parameters.AddWithValue("@QuizId",
                        Convert.ToInt32(ddlQuiz.SelectedValue));

                cn.Open();
                using (var dr = cm.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        lblTotalStudents.Text = dr["Students"] == DBNull.Value
                                               ? "0" : dr["Students"].ToString();

                        lblTotalAttempts.Text = dr["Attempts"] == DBNull.Value
                                               ? "0" : dr["Attempts"].ToString();

                        lblAvgScore.Text = dr["AvgScore"] == DBNull.Value
                                               ? "0"
                                               : Convert.ToDecimal(dr["AvgScore"]).ToString("0.0");

                        lblTopScore.Text = dr["TopScore"] == DBNull.Value
                                               ? "0" : dr["TopScore"].ToString();
                    }
                }
            }
        }

        // ══════════════════════════════════════════════════════════════════
        //  LOAD SCORE RANGES — Tutor's quizzes only
        // ══════════════════════════════════════════════════════════════════
        private void LoadScoreRanges()
        {
            string quizWhere = ddlQuiz.SelectedValue != "0"
                               ? "AND qa.QuizId = @QuizId"
                               : string.Empty;

            // Total count
            int total = 0;
            string sqlTotal = string.Format(@"
                SELECT COUNT(*)
                FROM   [DB].[dbo].[QuizAttempts] qa
                JOIN   [DB].[dbo].[Quizzes] q ON q.QuizId = qa.QuizId
                WHERE  q.CreatedBy = @TutorId {0}", quizWhere);

            using (var cn = new SqlConnection(CS))
            using (var cm = new SqlCommand(sqlTotal, cn))
            {
                cm.Parameters.AddWithValue("@TutorId", TutorId);
                if (ddlQuiz.SelectedValue != "0")
                    cm.Parameters.AddWithValue("@QuizId",
                        Convert.ToInt32(ddlQuiz.SelectedValue));
                cn.Open();
                object r = cm.ExecuteScalar();
                total = (r == null || r == DBNull.Value) ? 0 : Convert.ToInt32(r);
            }

            string[] ranges = new string[] { "81-100", "61-80", "41-60", "21-40", "0-20" };
            int[] mins = new int[] { 81, 61, 41, 21, 0 };
            int[] maxs = new int[] { 100, 80, 60, 40, 20 };

            var dt = new DataTable();
            dt.Columns.Add("Range");
            dt.Columns.Add("Cnt");
            dt.Columns.Add("Pct");

            for (int i = 0; i < ranges.Length; i++)
            {
                string sqlR = string.Format(@"
                    SELECT COUNT(*)
                    FROM   [DB].[dbo].[QuizAttempts] qa
                    JOIN   [DB].[dbo].[Quizzes] q ON q.QuizId = qa.QuizId
                    WHERE  q.CreatedBy  = @TutorId
                      AND  qa.Marks    >= @Min
                      AND  qa.Marks    <= @Max
                      {0}", quizWhere);

                int cnt = 0;
                using (var cn = new SqlConnection(CS))
                using (var cm = new SqlCommand(sqlR, cn))
                {
                    cm.Parameters.AddWithValue("@TutorId", TutorId);
                    cm.Parameters.AddWithValue("@Min", mins[i]);
                    cm.Parameters.AddWithValue("@Max", maxs[i]);
                    if (ddlQuiz.SelectedValue != "0")
                        cm.Parameters.AddWithValue("@QuizId",
                            Convert.ToInt32(ddlQuiz.SelectedValue));
                    cn.Open();
                    object r = cm.ExecuteScalar();
                    cnt = (r == null || r == DBNull.Value) ? 0 : Convert.ToInt32(r);
                }

                double pct = total > 0
                             ? Math.Round((double)cnt / total * 100)
                             : 0;
                dt.Rows.Add(ranges[i], cnt.ToString(), pct.ToString("0"));
            }

            rptScoreRange.DataSource = dt;
            rptScoreRange.DataBind();
        }

        // ══════════════════════════════════════════════════════════════════
        //  LOAD QUIZ STATS — Tutor's quizzes only
        // ══════════════════════════════════════════════════════════════════
        private void LoadQuizStats()
        {
            string sql = @"
                SELECT q.Title,
                       COUNT(*)                                              AS AttemptCount,
                       ISNULL(CAST(AVG(CAST(qa.Marks AS DECIMAL(6,1)))
                              AS NVARCHAR(20)), '0.0')                       AS AvgMarks,
                       ISNULL(MAX(qa.Marks), 0)                              AS TopMarks
                FROM   [DB].[dbo].[QuizAttempts] qa
                JOIN   [DB].[dbo].[Quizzes]      q ON q.QuizId = qa.QuizId
                WHERE  q.CreatedBy = @TutorId
                GROUP  BY q.QuizId, q.Title
                ORDER  BY AttemptCount DESC";

            using (var cn = new SqlConnection(CS))
            using (var cm = new SqlCommand(sql, cn))
            {
                cm.Parameters.AddWithValue("@TutorId", TutorId);
                cn.Open();
                var dt = new DataTable();
                dt.Load(cm.ExecuteReader());
                rptQuizStats.DataSource = dt;
                rptQuizStats.DataBind();
            }
        }

        // ══════════════════════════════════════════════════════════════════
        //  GRIDVIEW: RowDataBound
        // ══════════════════════════════════════════════════════════════════
        protected void gvLeaderboard_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.DataRow) return;

            var row = (DataRowView)e.Row.DataItem;
            int rank = row["RankPosition"] == DBNull.Value
                       ? 0 : Convert.ToInt32(row["RankPosition"]);

            // Rank badge
            var lblRankBadge = (Label)e.Row.FindControl("lblRankBadge");
            string badgeCss = rank == 1 ? "rank-badge rank-1"
                                : rank == 2 ? "rank-badge rank-2"
                                : rank == 3 ? "rank-badge rank-3"
                                : "rank-badge rank-n";
            lblRankBadge.Text = "<span class='" + badgeCss + "'>" + rank + "</span>";

            // Medal
            var lblMedal = (Label)e.Row.FindControl("lblMedal");
            if (rank == 1) lblMedal.Text = "🥇";
            else if (rank == 2) lblMedal.Text = "🥈";
            else if (rank == 3) lblMedal.Text = "🥉";
            else lblMedal.Text = string.Empty;

            // Avatar
            var lblAvatar = (Label)e.Row.FindControl("lblAvatar");
            string name = row["FullName"] == DBNull.Value
                               ? "S" : row["FullName"].ToString();
            string initial = name.Length > 0
                               ? name.Substring(0, 1).ToUpper() : "S";
            lblAvatar.Text = "<span class='av-sm'>" + initial + "</span>";

            // Score bar
            var lblScoreBar = (Label)e.Row.FindControl("lblScoreBar");
            int marks = row["Marks"] == DBNull.Value
                              ? 0 : Convert.ToInt32(row["Marks"]);
            int maxMarks = ViewState["MaxMarks"] != null
                              ? Convert.ToInt32(ViewState["MaxMarks"]) : 100;
            int barPct = maxMarks > 0
                              ? (int)Math.Round((double)marks / maxMarks * 100) : 0;
            lblScoreBar.Style["width"] = barPct + "%";
            lblScoreBar.Style["min-width"] = "4px";

            // In Time badge
            var lblInTime = (Label)e.Row.FindControl("lblInTime");
            bool inTime = false;
            if (row["IsWithinTimeLimit"] != DBNull.Value)
            {
                object v = row["IsWithinTimeLimit"];
                inTime = v is bool ? (bool)v : Convert.ToInt32(v) == 1;
            }
            lblInTime.Text = inTime
                ? "<span class='bdg b-yes'><i class='fas fa-check mr-1'></i>Yes</span>"
                : "<span class='bdg b-no'><i class='fas fa-times mr-1'></i>No</span>";

            // Row highlight
            if (rank == 1) e.Row.CssClass = "top1";
            else if (rank == 2) e.Row.CssClass = "top2";
            else if (rank == 3) e.Row.CssClass = "top3";
        }

        // ══════════════════════════════════════════════════════════════════
        //  GRIDVIEW: PageIndexChanging
        // ══════════════════════════════════════════════════════════════════
        protected void gvLeaderboard_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvLeaderboard.PageIndex = e.NewPageIndex;
            LoadLeaderboard(GetSafeSort(ddlSortBy.SelectedValue));
        }

        // ══════════════════════════════════════════════════════════════════
        //  DROPDOWN: Quiz changed
        // ══════════════════════════════════════════════════════════════════
        protected void ddlQuiz_SelectedIndexChanged(object sender, EventArgs e)
        {
            gvLeaderboard.PageIndex = 0;
            LoadLeaderboard(GetSafeSort(ddlSortBy.SelectedValue));
            LoadStats();
            LoadScoreRanges();
        }

        // ══════════════════════════════════════════════════════════════════
        //  DROPDOWN: Sort changed
        // ══════════════════════════════════════════════════════════════════
        protected void ddlSortBy_SelectedIndexChanged(object sender, EventArgs e)
        {
            gvLeaderboard.PageIndex = 0;
            LoadLeaderboard(GetSafeSort(ddlSortBy.SelectedValue));
        }

        // ══════════════════════════════════════════════════════════════════
        //  REPEATER: Score Range ItemDataBound
        // ══════════════════════════════════════════════════════════════════
        protected void rptScoreRange_Bound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item &&
                e.Item.ItemType != ListItemType.AlternatingItem) return;

            var row = (DataRowView)e.Item.DataItem;
            string pct = row["Pct"] == DBNull.Value ? "0" : row["Pct"].ToString();
            string cnt = row["Cnt"] == DBNull.Value ? "0" : row["Cnt"].ToString();
            var lblRangeBar = (Label)e.Item.FindControl("lblRangeBar");
            var lblRangeCnt = (Label)e.Item.FindControl("lblRangeCnt");
            lblRangeBar.Style["width"] = pct + "%";
            lblRangeBar.Style["min-width"] = "4px";
            lblRangeCnt.Text = cnt;
        }

        // ══════════════════════════════════════════════════════════════════
        //  HELPER: Safe sort clause
        // ══════════════════════════════════════════════════════════════════
        private string GetSafeSort(string value)
        {
            if (value == "Marks_ASC") return "bs.Marks ASC";
            if (value == "Time_ASC") return "bs.TimeTakenMinutes ASC";
            if (value == "Date_DESC") return "bs.CompletionDate DESC";
            return "bs.Marks DESC";
        }
    }
}