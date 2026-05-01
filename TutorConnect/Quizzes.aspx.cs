using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;

namespace TutorConnect
{
    public partial class Quizzes : System.Web.UI.Page
    {
        private readonly string cs =
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["StudentId"] == null)
            {
                Response.Redirect("StudentLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string name = Session["StudentName"]?.ToString() ?? "Student";
                lblStudentName.Text = name;
                lblInitial.Text = name.Length > 0
                    ? name[0].ToString().ToUpper() : "S";

                LoadQuizzes();
            }
        }

        private void LoadQuizzes()
        {
            int studentId = Convert.ToInt32(Session["StudentId"]);

            const string sql = @"
                SELECT
                    q.QuizId,
                    q.Title,
                    q.NumberOfQuestions,
                    q.TimeLimitMinutes,
                    q.CreatedBy,
                    q.CreatedDate,
                    q.Status                                          AS QuizStatus,
                    ISNULL(t.FullName, 'Instructor')                  AS CreatedByName,
                    COUNT(a.AttemptId)                                AS AttemptCount,
                    ISNULL(SUM(CASE WHEN a.CompletionDate IS NOT NULL THEN 1 ELSE 0 END), 0)
                                                                      AS CompletedAttempts,
                    ISNULL(MAX(CASE WHEN a.CompletionDate IS NOT NULL THEN a.Marks END), 0)
                                                                      AS BestScore,
                    ISNULL(MAX(CASE WHEN a.CompletionDate IS NOT NULL THEN a.AttemptId END), 0)
                                                                      AS LastAttemptId
                FROM Quizzes q
                LEFT JOIN Tutors t ON t.TutorId = q.CreatedBy
                LEFT JOIN QuizAttempts a ON a.QuizId    = q.QuizId
                                        AND a.StudentId = @sid
                WHERE q.Status IN ('Active','Draft')
                GROUP BY
                    q.QuizId, q.Title, q.NumberOfQuestions,
                    q.TimeLimitMinutes, q.CreatedBy, q.CreatedDate,
                    q.Status, t.FullName
                ORDER BY q.CreatedDate DESC";

            var list = new List<QuizViewModel>();

            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@sid", studentId);
                con.Open();

                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        int numQ = Convert.ToInt32(dr["NumberOfQuestions"]);
                        int bestScore = Convert.ToInt32(dr["BestScore"]);
                        int attempts = Convert.ToInt32(dr["AttemptCount"]);
                        int completedAt = Convert.ToInt32(dr["CompletedAttempts"]);
                        int lastAttempt = Convert.ToInt32(dr["LastAttemptId"]);

                        int scorePct = (numQ > 0 && completedAt > 0)
                            ? (int)Math.Round((double)bestScore / numQ * 100) : 0;

                        string statusKey, statusLabel;
                        if (completedAt > 0)
                        {
                            statusKey = "completed";
                            statusLabel = "Completed";
                        }
                        else if (attempts > 0)
                        {
                            statusKey = "pending";
                            statusLabel = "In Progress";
                        }
                        else
                        {
                            statusKey = "uncompleted";
                            statusLabel = "Not Started";
                        }

                        int qid = Convert.ToInt32(dr["QuizId"]);
                        string[] badgeClasses = { "badge-blue", "badge-green", "badge-orange", "badge-purple", "badge-red" };
                        string badgeClass = badgeClasses[qid % badgeClasses.Length];

                        string title = dr["Title"].ToString();
                        string subjectLbl = title.Split(' ').Length > 0
                            ? title.Split(' ')[0] : "Quiz";
                        if (subjectLbl.Length > 12) subjectLbl = subjectLbl.Substring(0, 12);

                        list.Add(new QuizViewModel
                        {
                            QuizId = qid,
                            Title = title,
                            NumberOfQuestions = numQ,
                            TimeLimitMinutes = Convert.ToInt32(dr["TimeLimitMinutes"]),
                            CreatedBy = Convert.ToInt32(dr["CreatedBy"]),
                            CreatedByName = dr["CreatedByName"].ToString(),
                            CreatedDate = Convert.ToDateTime(dr["CreatedDate"]),
                            Status = statusLabel,
                            StatusKey = statusKey,
                            AttemptCount = attempts,
                            CompletedAttempts = completedAt,
                            BestScore = bestScore,
                            LastAttemptId = lastAttempt,
                            ScorePct = scorePct,
                            BadgeClass = badgeClass,
                            SubjectLabel = subjectLbl
                        });
                    }
                }
            }

            int totalCompleted = list.Count(q => q.StatusKey == "completed");
            int totalPending = list.Count(q => q.StatusKey == "pending");
            int totalUncompleted = list.Count(q => q.StatusKey == "uncompleted");

            lblTotalQuizzes.Text = list.Count.ToString();
            lblCompletedQuizzes.Text = totalCompleted.ToString();
            lblPendingQuizzes.Text = totalPending.ToString();
            lblUncompletedQuizzes.Text = totalUncompleted.ToString();

            lblAvgScore.Text = list.Any(q => q.StatusKey == "completed")
                ? ((int)Math.Round(list.Where(q => q.StatusKey == "completed").Average(q => q.ScorePct))).ToString()
                : "0";

            if (list.Count == 0)
            {
                pnlEmpty.Visible = true;
                rptQuizzes.Visible = false;
            }
            else
            {
                pnlEmpty.Visible = false;
                rptQuizzes.DataSource = list;
                rptQuizzes.DataBind();
            }
        }

        protected string GetActionButton(string quizId, string statusKey,
                                         int completedAttempts, string lastAttemptId)
        {
            if (completedAttempts > 0)
                return string.Format(
                    "<a href='StudentQuizResult.aspx?attemptId={0}' class='btn-start outline'>" +
                    "<i class='fa-solid fa-eye'></i> Review</a>", lastAttemptId);

            if (statusKey == "pending")
                return string.Format(
                    "<a href='StudentAttempt.aspx?quizId={0}' class='btn-start btn-resume'>" +
                    "<i class='fa-solid fa-play'></i> Resume</a>", quizId);

            return string.Format(
                "<a href='StudentAttempt.aspx?quizId={0}' class='btn-start btn-take'>" +
                "<i class='fa-solid fa-play'></i> Start Quiz</a>", quizId);
        }
    }

    public class QuizViewModel
    {
        public int QuizId { get; set; }
        public string Title { get; set; }
        public int NumberOfQuestions { get; set; }
        public int TimeLimitMinutes { get; set; }
        public int CreatedBy { get; set; }
        public string CreatedByName { get; set; }
        public DateTime CreatedDate { get; set; }
        public string Status { get; set; }
        public string StatusKey { get; set; }
        public int AttemptCount { get; set; }
        public int CompletedAttempts { get; set; }
        public int BestScore { get; set; }
        public int LastAttemptId { get; set; }
        public int ScorePct { get; set; }
        public string BadgeClass { get; set; }
        public string SubjectLabel { get; set; }
    }
}