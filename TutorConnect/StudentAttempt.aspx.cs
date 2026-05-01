using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;

namespace TutorConnect
{
    public partial class StudentAttempt : System.Web.UI.Page
    {
        private readonly string cs =
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        private List<QuizQuestion> Questions
        {
            get
            {
                if (Session["QuizQuestions"] == null)
                    return new List<QuizQuestion>();
                return (List<QuizQuestion>)Session["QuizQuestions"];
            }
            set { Session["QuizQuestions"] = value; }
        }

        private Dictionary<int, string> Answers
        {
            get
            {
                if (Session["QuizAnswers"] == null)
                    return new Dictionary<int, string>();
                return (Dictionary<int, string>)Session["QuizAnswers"];
            }
            set { Session["QuizAnswers"] = value; }
        }

        private List<int> Marked
        {
            get
            {
                if (Session["QuizMarked"] == null)
                    return new List<int>();
                return (List<int>)Session["QuizMarked"];
            }
            set { Session["QuizMarked"] = value; }
        }

        // ════════════════════════════════════════════════
        //  PAGE LOAD
        // ════════════════════════════════════════════════
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["StudentId"] == null)
            { Response.Redirect("StudentLogin.aspx"); return; }

            if (!IsPostBack)
            {
                if (!int.TryParse(Request.QueryString["quizId"], out int quizId))
                { Response.Redirect("Quizzes.aspx"); return; }

                hfQuizId.Value = quizId.ToString();
                hfCurrentIndex.Value = "0";
                hfAnswersJson.Value = "{}";
                hfMarkedJson.Value = "[]";
                hfSelectedOption.Value = "";
                hfNavAction.Value = "";

                // Load questions from DB into session
                Questions = LoadQuestionsFromDb(quizId);
                hfTotalQuestions.Value = Questions.Count.ToString();

                // Create or resume attempt
                hfAttemptId.Value = CreateOrResumeAttempt(quizId).ToString();

                // Load quiz title + timer
                LoadQuizMeta(quizId);

                // Render first question
                RenderQuestion(0);
                RefreshSidebar(0);
            }
        }

        // ════════════════════════════════════════════════
        //  LOAD QUIZ META
        // ════════════════════════════════════════════════
        private void LoadQuizMeta(int quizId)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                const string q = "SELECT Title, TimeLimitMinutes FROM Quizzes WHERE QuizId=@id";
                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@id", quizId);
                con.Open();
                using (var dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        lblQuizTitle.Text = dr["Title"].ToString();
                        hfTimeLimitSec.Value = (Convert.ToInt32(dr["TimeLimitMinutes"]) * 60).ToString();
                    }
                }
            }

            string name = Session["StudentName"]?.ToString() ?? "S";
            lblTopInitial.Text = name.Length > 0 ? name[0].ToString().ToUpper() : "S";
        }

        // ════════════════════════════════════════════════
        //  LOAD QUESTIONS FROM DB
        // ════════════════════════════════════════════════
        private List<QuizQuestion> LoadQuestionsFromDb(int quizId)
        {
            var list = new List<QuizQuestion>();
            using (SqlConnection con = new SqlConnection(cs))
            {
                const string q = @"
                    SELECT QuestionId, QuestionText,
                           OptionA, OptionB, OptionC, OptionD, CorrectAnswer
                    FROM   Questions
                    WHERE  QuizId = @id
                    ORDER  BY QuestionId";
                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@id", quizId);
                con.Open();
                using (var dr = cmd.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        list.Add(new QuizQuestion
                        {
                            QuestionId = Convert.ToInt32(dr["QuestionId"]),
                            QuestionText = dr["QuestionText"].ToString(),
                            OptionA = dr["OptionA"].ToString(),
                            OptionB = dr["OptionB"].ToString(),
                            OptionC = dr["OptionC"].ToString(),
                            OptionD = dr["OptionD"].ToString(),
                            CorrectAnswer = dr["CorrectAnswer"].ToString()
                        });
                    }
                }
            }
            return list;
        }

        // ════════════════════════════════════════════════
        //  CREATE OR RESUME ATTEMPT
        // ════════════════════════════════════════════════
        private int CreateOrResumeAttempt(int quizId)
        {
            int studentId = Convert.ToInt32(Session["StudentId"]);
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                const string checkQ = @"
                    SELECT TOP 1 AttemptId FROM QuizAttempts
                    WHERE  QuizId=@q AND StudentId=@s AND CompletionDate IS NULL
                    ORDER  BY AttemptId DESC";
                SqlCommand chk = new SqlCommand(checkQ, con);
                chk.Parameters.AddWithValue("@q", quizId);
                chk.Parameters.AddWithValue("@s", studentId);
                object ex = chk.ExecuteScalar();
                if (ex != null && ex != DBNull.Value)
                    return Convert.ToInt32(ex);

                const string ins = @"
                    INSERT INTO QuizAttempts
                        (QuizId, StudentId, Marks, TimeTakenMinutes, RequestedBy, IsWithinTimeLimit)
                    VALUES (@q, @s, 0, 0, @s, 1);
                    SELECT SCOPE_IDENTITY();";
                SqlCommand ic = new SqlCommand(ins, con);
                ic.Parameters.AddWithValue("@q", quizId);
                ic.Parameters.AddWithValue("@s", studentId);
                return Convert.ToInt32(ic.ExecuteScalar());
            }
        }

        // ════════════════════════════════════════════════
        //  RENDER QUESTION
        // ════════════════════════════════════════════════
        private void RenderQuestion(int index)
        {
            var qs = Questions;
            if (qs.Count == 0)
            {
                lblQuestionText.Text = "No questions found for this quiz.";
                return;
            }

            index = Math.Max(0, Math.Min(index, qs.Count - 1));
            hfCurrentIndex.Value = index.ToString();

            var q = qs[index];

            lblQBadge.Text = string.Format("Question {0} of {1}", index + 1, qs.Count);
            lblQuestionText.Text = q.QuestionText;
            lblOptA.Text = q.OptionA;
            lblOptB.Text = q.OptionB;
            lblOptC.Text = q.OptionC;
            lblOptD.Text = q.OptionD;
            lblPoints.Text = "4.0";
            lblDifficulty.Text = "Medium";
            lblDifficulty.CssClass = "q-diff-medium";
            imgQuestion.Visible = false;

            // Restore saved answer so JS can highlight it
            var answers = Answers;
            hfSelectedOption.Value = answers.ContainsKey(index) ? answers[index] : "";

            btnPrev.Enabled = (index > 0);
            btnNext.Text = (index >= qs.Count - 1) ? "Finish" : "Save and Next";
        }

        // ════════════════════════════════════════════════
        //  REFRESH SIDEBAR STATS + NAV GRID
        // ════════════════════════════════════════════════
        private void RefreshSidebar(int currentIdx)
        {
            var qs = Questions;
            var answers = Answers;
            var marked = Marked;
            int total = qs.Count;

            int answered = answers.Count;
            int markedCnt = marked.Count;
            int remaining = total - answered;
            int notVisited = total - answered;
            int pct = total > 0 ? (answered * 100 / total) : 0;

            lblAnsweredCount.Text = answered.ToString();
            lblNotVisitedCount.Text = notVisited.ToString();
            lblMarkedCount.Text = markedCnt.ToString();
            lblRemainingCount.Text = remaining.ToString();
            lblProgressPct.Text = pct.ToString();
            hfProgPct.Value = pct.ToString();

            var navData = new List<object>();
            for (int i = 0; i < total; i++)
            {
                string css;
                if (i == currentIdx) css = "current";
                else if (marked.Contains(i)) css = "marked";
                else if (answers.ContainsKey(i)) css = "answered";
                else css = "";

                navData.Add(new
                {
                    Index = i,
                    DisplayNum = (i + 1).ToString(),
                    CssState = css
                });
            }
            rptNavButtons.DataSource = navData;
            rptNavButtons.DataBind();
        }

        // ════════════════════════════════════════════════
        //  SAVE ANSWER TO DB + SESSION
        // ════════════════════════════════════════════════
        private void SaveAnswer(int qIndex, string option)
        {
            if (string.IsNullOrEmpty(option)) return;
            var qs = Questions;
            if (qIndex < 0 || qIndex >= qs.Count) return;

            var q = qs[qIndex];
            int attemptId = Convert.ToInt32(hfAttemptId.Value);
            bool correct = option.Trim().ToUpper() == q.CorrectAnswer.Trim().ToUpper();

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                const string upsert = @"
                    IF EXISTS (SELECT 1 FROM AttemptAnswers
                               WHERE AttemptId=@aid AND QuestionId=@qid)
                        UPDATE AttemptAnswers
                        SET    SelectedAnswer=@sel, IsCorrect=@cor
                        WHERE  AttemptId=@aid AND QuestionId=@qid
                    ELSE
                        INSERT INTO AttemptAnswers
                               (AttemptId, QuestionId, SelectedAnswer, IsCorrect)
                        VALUES (@aid, @qid, @sel, @cor)";
                SqlCommand cmd = new SqlCommand(upsert, con);
                cmd.Parameters.AddWithValue("@aid", attemptId);
                cmd.Parameters.AddWithValue("@qid", q.QuestionId);
                cmd.Parameters.AddWithValue("@sel", option);
                cmd.Parameters.AddWithValue("@cor", correct);
                cmd.ExecuteNonQuery();
            }

            var answers = Answers;
            answers[qIndex] = option;
            Answers = answers;
        }

        // ════════════════════════════════════════════════
        //  BUTTON: NEXT  (also handles sidebar nav)
        // ════════════════════════════════════════════════
        protected void btnNext_Click(object sender, EventArgs e)
        {
            int currentIdx = Convert.ToInt32(hfCurrentIndex.Value);
            string selected = hfSelectedOption.Value;
            string action = hfNavAction.Value;

            if (!string.IsNullOrEmpty(selected))
                SaveAnswer(currentIdx, selected);

            int nextIdx;
            if (action == "nav")
                nextIdx = Convert.ToInt32(hfCurrentIndex.Value);
            else
                nextIdx = Math.Min(currentIdx + 1, Questions.Count - 1);

            hfNavAction.Value = "";

            RenderQuestion(nextIdx);
            RefreshSidebar(nextIdx);
            ShowToast("Answer saved at " + DateTime.Now.ToString("hh:mm tt"));
        }

        // ════════════════════════════════════════════════
        //  BUTTON: PREVIOUS
        // ════════════════════════════════════════════════
        protected void btnPrev_Click(object sender, EventArgs e)
        {
            int currentIdx = Convert.ToInt32(hfCurrentIndex.Value);
            string selected = hfSelectedOption.Value;

            if (!string.IsNullOrEmpty(selected))
                SaveAnswer(currentIdx, selected);

            int prevIdx = Math.Max(0, currentIdx - 1);
            RenderQuestion(prevIdx);
            RefreshSidebar(prevIdx);
        }

        // ════════════════════════════════════════════════
        //  BUTTON: MARK FOR REVIEW
        // ════════════════════════════════════════════════
        protected void btnMark_Click(object sender, EventArgs e)
        {
            int currentIdx = Convert.ToInt32(hfCurrentIndex.Value);
            var marked = Marked;

            if (marked.Contains(currentIdx)) marked.Remove(currentIdx);
            else marked.Add(currentIdx);

            Marked = marked;
            hfMarkedJson.Value = "[" + string.Join(",", marked) + "]";

            RenderQuestion(currentIdx);
            RefreshSidebar(currentIdx);
        }

        // ════════════════════════════════════════════════
        //  BUTTON: FINAL SUBMIT
        //  Only this method writes Marks + CompletionDate.
        //  If the student closes the tab or clicks Cancel,
        //  CompletionDate stays NULL and the score is never saved.
        // ════════════════════════════════════════════════
        protected void btnFinalSubmit_Click(object sender, EventArgs e)
        {
            int currentIdx = Convert.ToInt32(hfCurrentIndex.Value);
            string selected = hfSelectedOption.Value;
            if (!string.IsNullOrEmpty(selected))
                SaveAnswer(currentIdx, selected);

            int attemptId = Convert.ToInt32(hfAttemptId.Value);
            int score = CalculateScore(attemptId);

            // Calculate actual time taken: limit - remaining
            int limitSec = Convert.ToInt32(hfTimeLimitSec.Value);
            int timeTaken = limitSec > 0 ? (limitSec / 60) : 0;

            using (SqlConnection con = new SqlConnection(cs))
            {
                const string upd = @"
                    UPDATE QuizAttempts
                    SET    Marks              = @m,
                           CompletionDate     = GETDATE(),
                           TimeTakenMinutes   = @t,
                           IsWithinTimeLimit  = 1
                    WHERE  AttemptId = @aid";
                SqlCommand cmd = new SqlCommand(upd, con);
                cmd.Parameters.AddWithValue("@m", score);
                cmd.Parameters.AddWithValue("@t", timeTaken);
                cmd.Parameters.AddWithValue("@aid", attemptId);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            // Clear session
            Session.Remove("QuizQuestions");
            Session.Remove("QuizAnswers");
            Session.Remove("QuizMarked");

            Response.Redirect("StudentQuizResult.aspx?attemptId=" + attemptId);
        }

        // ════════════════════════════════════════════════
        //  CALCULATE SCORE
        // ════════════════════════════════════════════════
        private int CalculateScore(int attemptId)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                const string q = @"
                    SELECT COUNT(*) FROM AttemptAnswers
                    WHERE  AttemptId=@aid AND IsCorrect=1";
                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@aid", attemptId);
                con.Open();
                return Convert.ToInt32(cmd.ExecuteScalar());
            }
        }

        // ════════════════════════════════════════════════
        //  SHOW TOAST VIA JS
        // ════════════════════════════════════════════════
        private void ShowToast(string msg)
        {
            string safe = msg.Replace("'", "\\'");
            ClientScript.RegisterStartupScript(GetType(), "toast",
                string.Format("window.addEventListener('load',function(){{showToast('{0}');}});", safe), true);
        }
    }

    // ════════════════════════════════════════════════
    //  MODEL
    // ════════════════════════════════════════════════
    public class QuizQuestion
    {
        public int QuestionId { get; set; }
        public string QuestionText { get; set; }
        public string OptionA { get; set; }
        public string OptionB { get; set; }
        public string OptionC { get; set; }
        public string OptionD { get; set; }
        public string CorrectAnswer { get; set; }
    }
}