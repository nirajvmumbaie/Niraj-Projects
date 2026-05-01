using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace TutorConnect
{
    public partial class TutorQuizCreate : Page
    {
        private readonly string cs =
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["TutorId"] == null)
            {
                Response.Redirect("TutorLogin.aspx");
                return;
            }
        }

        // ─────────────────────────────────────────────
        // STEP 1 — Create Quiz record
        // ─────────────────────────────────────────────
        protected void btnCreateQuiz_Click(object sender, EventArgs e)
        {
            pnlMsg.Visible = false;
            pnlQMsg.Visible = false;

            if (!int.TryParse(txtNumberOfQuestions.Text.Trim(), out int maxQ) || maxQ < 1)
            {
                ShowError("Enter a valid number of questions (minimum 1).");
                return;
            }
            if (!int.TryParse(txtTimeLimit.Text.Trim(), out int timeLimit) || timeLimit < 1)
            {
                ShowError("Enter a valid time limit in minutes.");
                return;
            }
            if (string.IsNullOrWhiteSpace(txtTitle.Text))
            {
                ShowError("Quiz title is required.");
                return;
            }

            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand(@"
                INSERT INTO Quizzes
                    (Title, NumberOfQuestions, TimeLimitMinutes,
                     CreatedBy, CreatedDate, Status)
                OUTPUT INSERTED.QuizId
                VALUES
                    (@T, @N, @Time, @Tutor, GETDATE(), 'Draft')", con))
            {
                cmd.Parameters.AddWithValue("@T", txtTitle.Text.Trim());
                cmd.Parameters.AddWithValue("@N", maxQ);
                cmd.Parameters.AddWithValue("@Time", timeLimit);
                cmd.Parameters.AddWithValue("@Tutor", Session["TutorId"]);

                con.Open();
                int quizId = (int)cmd.ExecuteScalar();

                ViewState["QuizId"] = quizId;
                ViewState["MaxQuestions"] = maxQ;
            }

            // Lock quiz info fields
            txtTitle.Enabled = false;
            txtNumberOfQuestions.Enabled = false;
            txtTimeLimit.Enabled = false;
            btnCreateQuiz.Enabled = false;

            // Update live preview
            lblPreviewTitle.Text = txtTitle.Text.Trim();
            lblPreviewQ.Text = maxQ + " questions";
            lblPreviewTime.Text = timeLimit + " minutes";
            lblPreviewStatus.Text = "&#9679; Draft";
            lblPreviewStatus.Style["background"] = "#DBEAFE";
            lblPreviewStatus.Style["color"] = "#1D4ED8";
            lblPreviewStatus.Style["border"] = "1px solid #BFDBFE";

            pnlQuestions.Visible = true;
            pnlQList.Visible = true;

            LoadQuestions();
        }

        // ─────────────────────────────────────────────
        // STEP 2 — Add a Question
        // ─────────────────────────────────────────────
        protected void btnAddQuestion_Click(object sender, EventArgs e)
        {
            pnlQMsg.Visible = false;

            // Validate
            if (string.IsNullOrWhiteSpace(txtQuestionText.Text) ||
                string.IsNullOrWhiteSpace(txtOptionA.Text) ||
                string.IsNullOrWhiteSpace(txtOptionB.Text) ||
                string.IsNullOrWhiteSpace(txtOptionC.Text) ||
                string.IsNullOrWhiteSpace(txtOptionD.Text))
            {
                ShowQuestionMsg("Please fill in the question and all four options.");
                return;
            }

            int quizId = Convert.ToInt32(ViewState["QuizId"]);
            int max = Convert.ToInt32(ViewState["MaxQuestions"]);

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                // Check current count
                SqlCommand countCmd = new SqlCommand(
                    "SELECT COUNT(*) FROM Questions WHERE QuizId = @Q", con);
                countCmd.Parameters.AddWithValue("@Q", quizId);
                int count = (int)countCmd.ExecuteScalar();

                if (count >= max)
                {
                    ShowQuestionMsg("Maximum question limit reached. Click Finish to publish.");
                    return;
                }

                SqlCommand cmd = new SqlCommand(@"
                    INSERT INTO Questions
                        (QuizId, QuestionText,
                         OptionA, OptionB, OptionC, OptionD,
                         CorrectAnswer)
                    VALUES
                        (@QuizId, @Q, @A, @B, @C, @D, @Correct)", con);

                cmd.Parameters.AddWithValue("@QuizId", quizId);
                cmd.Parameters.AddWithValue("@Q", txtQuestionText.Text.Trim());
                cmd.Parameters.AddWithValue("@A", txtOptionA.Text.Trim());
                cmd.Parameters.AddWithValue("@B", txtOptionB.Text.Trim());
                cmd.Parameters.AddWithValue("@C", txtOptionC.Text.Trim());
                cmd.Parameters.AddWithValue("@D", txtOptionD.Text.Trim());
                cmd.Parameters.AddWithValue("@Correct", ddlCorrectAnswer.SelectedValue);

                cmd.ExecuteNonQuery();
            }

            ClearQuestionForm();
            LoadQuestions();
        }

        // ─────────────────────────────────────────────
        // STEP 3 — Finish & Publish
        // ─────────────────────────────────────────────
        protected void btnFinishQuiz_Click(object sender, EventArgs e)
        {
            int quizId = Convert.ToInt32(ViewState["QuizId"]);

            // Update status to Active
            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand(
                "UPDATE Quizzes SET Status = 'Active' WHERE QuizId = @Q", con))
            {
                cmd.Parameters.AddWithValue("@Q", quizId);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            string title = txtTitle.Text.Trim();
            int max = Convert.ToInt32(ViewState["MaxQuestions"]);

            lblCompletedQuizInfo.Text =
                $"\"{title}\" with {max} questions has been published and is now available to students.";

            ViewState.Clear();

            // Hide main, show success
            pnlMain.Visible = false;
            pnlQuizCompleted.Visible = true;

            // Confetti + redirect after 4s
            ClientScript.RegisterStartupScript(GetType(), "confetti",
                "launchConfetti(); setTimeout(function(){ window.location='TutorQuiz.aspx'; }, 4000);",
                true);
        }

        // ─────────────────────────────────────────────
        // Load questions into repeater + update progress
        // ─────────────────────────────────────────────
        private void LoadQuestions()
        {
            int quizId = Convert.ToInt32(ViewState["QuizId"]);
            int max = Convert.ToInt32(ViewState["MaxQuestions"]);

            using (SqlConnection con = new SqlConnection(cs))
            using (SqlDataAdapter da = new SqlDataAdapter(
                "SELECT * FROM Questions WHERE QuizId = @Q ORDER BY QuestionId",
                con))
            {
                da.SelectCommand.Parameters.AddWithValue("@Q", quizId);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptQuestions.DataSource = dt;
                rptQuestions.DataBind();

                int count = dt.Rows.Count;
                int pct = max > 0 ? (count * 100) / max : 0;

                lblProgressText.Text = count + " / " + max + " Questions Added";
                progressBar.Style["width"] = pct + "%";
                btnFinishQuiz.Visible = (count == max);
            }
        }

        // ─────────────────────────────────────────────
        // Helpers
        // ─────────────────────────────────────────────
        private void ClearQuestionForm()
        {
            txtQuestionText.Text = string.Empty;
            txtOptionA.Text = string.Empty;
            txtOptionB.Text = string.Empty;
            txtOptionC.Text = string.Empty;
            txtOptionD.Text = string.Empty;
            ddlCorrectAnswer.SelectedIndex = 0;
        }

        private void ShowError(string msg)
        {
            pnlMsg.Visible = true;
            lblMessage.Text = msg;
        }

        private void ShowQuestionMsg(string msg)
        {
            pnlQMsg.Visible = true;
            lblQuestionMsg.Text = msg;
        }
    }
}