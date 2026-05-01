using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI.WebControls;

namespace TutorConnect
{
    public partial class StudentQuizResult : System.Web.UI.Page
    {
        private readonly string cs =
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        private const int PREVIEW_COUNT = 4;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["StudentId"] == null)
            { Response.Redirect("StudentLogin.aspx"); return; }

            if (!IsPostBack)
            {
                string name = Session["StudentName"]?.ToString() ?? "Student";
                lblStudentName.Text = name;
                lblInitial.Text = name.Length > 0 ? name[0].ToString().ToUpper() : "S";

                // Case 1: Review button passes attemptId directly
                if (int.TryParse(Request.QueryString["attemptId"], out int attemptId))
                {
                    LoadResult(attemptId, false);
                    return;
                }

                // Case 2: quizId passed (e.g. from Start Quiz or direct nav)
                if (int.TryParse(Request.QueryString["quizId"], out int quizId))
                {
                    int studentId = Convert.ToInt32(Session["StudentId"]);
                    int existingAttemptId = GetCompletedAttemptId(quizId, studentId);

                    if (existingAttemptId > 0)
                        LoadResult(existingAttemptId, false);
                    else
                        ShowNotAttempted(quizId);

                    return;
                }

                Response.Redirect("Quizzes.aspx");
            }
        }

        // ── Check for completed attempt ──────────────────────
        private int GetCompletedAttemptId(int quizId, int studentId)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                const string sql = @"
                    SELECT TOP 1 AttemptId
                    FROM   QuizAttempts
                    WHERE  QuizId    = @qid
                      AND  StudentId = @sid
                      AND  CompletionDate IS NOT NULL
                    ORDER  BY CompletionDate DESC";

                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@qid", quizId);
                cmd.Parameters.AddWithValue("@sid", studentId);
                con.Open();
                object r = cmd.ExecuteScalar();
                return r != null ? Convert.ToInt32(r) : 0;
            }
        }

        // ── Show blocked "not attempted" screen ──────────────
        private void ShowNotAttempted(int quizId)
        {
            heroCard.Visible = false;
            resultLayout.Visible = false;
            pnlNotAttempted.Visible = true;
            hfNotAttemptedQuizId.Value = quizId.ToString();

            using (SqlConnection con = new SqlConnection(cs))
            {
                const string sql = @"
                    SELECT q.Title, q.NumberOfQuestions, q.TimeLimitMinutes,
                           ISNULL(t.FullName,'Instructor') AS TutorName
                    FROM   Quizzes q
                    LEFT   JOIN Tutors t ON t.TutorId = q.CreatedBy
                    WHERE  q.QuizId = @qid";

                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@qid", quizId);
                con.Open();
                using (var dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        lblNATitle.Text = dr["Title"].ToString();
                        lblNAQuestions.Text = dr["NumberOfQuestions"].ToString();
                        lblNATime.Text = dr["TimeLimitMinutes"].ToString();
                        lblNATutor.Text = dr["TutorName"].ToString();
                    }
                }
            }
        }

        // ── Load full result ──────────────────────────────────
        private void LoadResult(int attemptId, bool showAll)
        {
            heroCard.Visible = true;
            resultLayout.Visible = true;
            pnlNotAttempted.Visible = false;

            AttemptInfo info = LoadAttemptInfo(attemptId);
            if (info == null) { Response.Redirect("Quizzes.aspx"); return; }

            int total = info.TotalQuestions;
            int correct = info.Marks;
            int wrong = total - correct;
            int pct = total > 0 ? (int)Math.Round((double)correct / total * 100) : 0;
            int wpct = 100 - pct;

            // Hero
            lblQuizTitle.Text = info.QuizTitle;
            lblQuizMeta.Text = "Module Review";
            lblGrade.Text = GetGrade(pct);
            lblDateSubmitted.Text = info.CompletionDate.ToString("MMM dd, yyyy");
            lblTimeTaken.Text = FormatMinutes(info.TimeTakenMinutes);
            lblTotalMarks.Text = correct + " / " + total;
            lblInsight.Text = GetInsight(pct);
            lblVerdict.Text = GetVerdict(pct);
            lblVerdictSub.Text = GetVerdictSub(pct);

            // Sidebar
            lblSidePct.Text = pct + "%";
            lblPerfLabel.Text = GetPerfLabel(pct);
            lblPerfSub.Text = "You only missed " + wrong + " mark" + (wrong == 1 ? "" : "s") + " across the entire assessment.";
            lblBarCorrectPct.Text = pct + "%";
            lblBarWrongPct.Text = wpct + "%";
            lblTotalAttempted.Text = total + " / " + total;
            lblGlobalRank.Text = GetGlobalRank(attemptId, info.QuizId);
            lblCorrectCount.Text = correct.ToString();
            lblIncorrectCount.Text = wrong.ToString();

            int avgSec = total > 0 ? (info.TimeTakenMinutes * 60) / total : 0;
            lblAvgTime.Text = avgSec + " sec";
            lblPace.Text = avgSec < 90 ? "Optimized" : avgSec < 150 ? "Moderate" : "Slow";

            lblCoachTip.Text = GetCoachTip(pct);
            lblHelpSub.Text = "Book a 1:1 session with your tutor";

            hfScorePct.Value = pct.ToString();
            hfCorrectPct.Value = pct.ToString();
            hfWrongPct.Value = wpct.ToString();

            // Questions
            var questions = LoadQuestionReview(attemptId);
            lblShowingCount.Text = questions.Count.ToString();

            rptQuestions.DataSource = showAll
                ? questions
                : questions.Take(PREVIEW_COUNT).ToList();
            rptQuestions.DataBind();

            pnlViewAll.Visible = !showAll && questions.Count > PREVIEW_COUNT;
            if (pnlViewAll.Visible)
                btnViewAll.Text = "View All " + questions.Count + " Questions";

            ViewState["AttemptId"] = attemptId;
        }

        // ── DB: attempt header ────────────────────────────────
        private AttemptInfo LoadAttemptInfo(int attemptId)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                const string sql = @"
                    SELECT a.AttemptId, a.QuizId, a.Marks,
                           a.TimeTakenMinutes, a.CompletionDate,
                           q.Title             AS QuizTitle,
                           q.NumberOfQuestions AS TotalQuestions
                    FROM   QuizAttempts a
                    INNER  JOIN Quizzes q ON q.QuizId = a.QuizId
                    WHERE  a.AttemptId = @aid";

                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@aid", attemptId);
                con.Open();
                using (var dr = cmd.ExecuteReader())
                {
                    if (!dr.Read()) return null;
                    return new AttemptInfo
                    {
                        AttemptId = Convert.ToInt32(dr["AttemptId"]),
                        QuizId = Convert.ToInt32(dr["QuizId"]),
                        Marks = Convert.ToInt32(dr["Marks"]),
                        TimeTakenMinutes = Convert.ToInt32(dr["TimeTakenMinutes"]),
                        CompletionDate = dr["CompletionDate"] != DBNull.Value
                                             ? Convert.ToDateTime(dr["CompletionDate"])
                                             : DateTime.Now,
                        QuizTitle = dr["QuizTitle"].ToString(),
                        TotalQuestions = Convert.ToInt32(dr["TotalQuestions"])
                    };
                }
            }
        }

        // ── DB: question review ───────────────────────────────
        private List<QuestionReviewItem> LoadQuestionReview(int attemptId)
        {
            var list = new List<QuestionReviewItem>();
            using (SqlConnection con = new SqlConnection(cs))
            {
                const string sql = @"
                    SELECT q.QuestionId, q.QuestionText,
                           q.OptionA, q.OptionB, q.OptionC, q.OptionD,
                           q.CorrectAnswer,
                           ISNULL(aa.SelectedAnswer,'') AS SelectedAnswer,
                           ISNULL(aa.IsCorrect, 0)      AS IsCorrect
                    FROM   Questions q
                    INNER  JOIN QuizAttempts a  ON a.QuizId = q.QuizId
                    LEFT   JOIN AttemptAnswers aa
                           ON  aa.AttemptId  = a.AttemptId
                           AND aa.QuestionId = q.QuestionId
                    WHERE  a.AttemptId = @aid
                    ORDER  BY q.QuestionId";

                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@aid", attemptId);
                con.Open();
                int num = 1;
                using (var dr = cmd.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        string sel = dr["SelectedAnswer"].ToString().Trim().ToUpper();
                        string corr = dr["CorrectAnswer"].ToString().Trim().ToUpper();
                        list.Add(new QuestionReviewItem
                        {
                            QuestionNumber = num++,
                            QuestionText = dr["QuestionText"].ToString(),
                            IsCorrect = Convert.ToBoolean(dr["IsCorrect"]),
                            SelectedAnswerText = GetOptionText(dr, sel),
                            CorrectAnswerText = GetOptionText(dr, corr),
                            Explanation = BuildExplanation(GetOptionText(dr, corr))
                        });
                    }
                }
            }
            return list;
        }

        // ── DB: global rank ───────────────────────────────────
        private string GetGlobalRank(int attemptId, int quizId)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                const string rankSql = @"
                    SELECT COUNT(*) + 1 FROM QuizAttempts
                    WHERE  QuizId = @qid AND CompletionDate IS NOT NULL
                      AND  Marks  > (SELECT Marks FROM QuizAttempts WHERE AttemptId = @aid)";

                SqlCommand cmd = new SqlCommand(rankSql, con);
                cmd.Parameters.AddWithValue("@qid", quizId);
                cmd.Parameters.AddWithValue("@aid", attemptId);
                con.Open();
                int rank = Convert.ToInt32(cmd.ExecuteScalar());

                SqlCommand cnt = new SqlCommand(
                    "SELECT COUNT(*) FROM QuizAttempts WHERE QuizId=@qid AND CompletionDate IS NOT NULL", con);
                cnt.Parameters.AddWithValue("@qid", quizId);
                int total = Convert.ToInt32(cnt.ExecuteScalar());
                return "#" + rank + " / " + total;
            }
        }

        // ── Button events ─────────────────────────────────────
        protected void btnViewAll_Click(object sender, EventArgs e)
        {
            LoadResult(Convert.ToInt32(ViewState["AttemptId"]), true);
        }

        protected void btnDownloadPdf_Click(object sender, EventArgs e)
        {
            ClientScript.RegisterStartupScript(GetType(), "pdf", "window.print();", true);
        }

        // ── Pure helpers ──────────────────────────────────────
        private string GetOptionText(System.Data.IDataReader dr, string letter)
        {
            if (string.IsNullOrEmpty(letter)) return "Not Answered";
            switch (letter)
            {
                case "A": return dr["OptionA"].ToString();
                case "B": return dr["OptionB"].ToString();
                case "C": return dr["OptionC"].ToString();
                case "D": return dr["OptionD"].ToString();
                default: return letter;
            }
        }

        private string BuildExplanation(string correctAnswer)
        {
            return string.IsNullOrEmpty(correctAnswer)
                ? "The correct answer has been highlighted above."
                : "The correct answer is <strong>" + correctAnswer + "</strong>. " +
                  "Review this topic in your study materials for a deeper understanding.";
        }

        private string GetGrade(int p)
        {
            if (p >= 90) return "A+";
            if (p >= 80) return "A";
            if (p >= 70) return "B+";
            if (p >= 60) return "B";
            if (p >= 50) return "C";
            return "F";
        }

        private string GetVerdict(int p)
        {
            if (p >= 90) return "Outstanding!";
            if (p >= 80) return "Excellent!";
            if (p >= 70) return "Great Job!";
            if (p >= 60) return "Good Effort!";
            if (p >= 50) return "Keep Going!";
            return "Need Improvement";
        }

        private string GetVerdictSub(int p)
        {
            if (p >= 90) return "You demonstrated exceptional understanding of the subject matter.";
            if (p >= 80) return "Excellent work! You have a strong grasp of the material.";
            if (p >= 70) return "Good understanding shown. Review a few topics to reach excellence.";
            if (p >= 60) return "Decent effort. A bit more practice will get you to the next level.";
            return "Keep studying and you will see improvement soon.";
        }

        private string GetPerfLabel(int p)
        {
            if (p >= 90) return "High Accuracy";
            if (p >= 75) return "Good Accuracy";
            if (p >= 60) return "Average Accuracy";
            return "Low Accuracy";
        }

        private string GetInsight(int p)
        {
            if (p >= 90) return "Your performance is in the top 5% of all participants. Outstanding result!";
            if (p >= 75) return "Strong performance! Review any missed questions to reach 100%.";
            if (p >= 60) return "Good effort. Revisit the weaker areas to boost your score further.";
            return "Keep practising. Review incorrect answers and study the explanations carefully.";
        }

        private string GetCoachTip(int p)
        {
            if (p >= 90) return "Your speed is great! Try to double-check any questions you found challenging to push towards a perfect score.";
            if (p >= 75) return "You're doing well! Focus on the questions you got wrong and review those specific topics.";
            if (p >= 60) return "Good start! Spend extra time reviewing the questions you missed and their explanations.";
            return "Don't give up! Break down each topic into smaller parts and practise daily to see improvement.";
        }

        private string FormatMinutes(int minutes)
        {
            return (minutes % 60) + "m 0s";
        }
    }

    public class AttemptInfo
    {
        public int AttemptId { get; set; }
        public int QuizId { get; set; }
        public int Marks { get; set; }
        public int TimeTakenMinutes { get; set; }
        public DateTime CompletionDate { get; set; }
        public string QuizTitle { get; set; }
        public int TotalQuestions { get; set; }
    }

    public class QuestionReviewItem
    {
        public int QuestionNumber { get; set; }
        public string QuestionText { get; set; }
        public bool IsCorrect { get; set; }
        public string SelectedAnswerText { get; set; }
        public string CorrectAnswerText { get; set; }
        public string Explanation { get; set; }
    }
}