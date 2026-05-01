using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TutorConnect
{
    public partial class TutorAssignment : Page
    {
        private string CS =>
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        private int TID =>
            Session["TutorId"] != null ? Convert.ToInt32(Session["TutorId"]) : 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (TID == 0) { Response.Redirect("TutorLogin.aspx"); return; }

            if (!IsPostBack)
            {
                ltlName.Text = Session["TutorName"]?.ToString() ?? "Tutor";
                txtDL.Attributes["min"] = DateTime.Today.ToString("yyyy-MM-dd");
                BindStudents();
                LoadList();
            }
        }

        // ─────────────────────────────────────────────
        // Load students dropdown
        // ─────────────────────────────────────────────
        private void BindStudents()
        {
            try
            {
                using (SqlConnection c = new SqlConnection(CS))
                {
                    c.Open();

                    SqlCommand q = new SqlCommand(@"
                        SELECT DISTINCT s.StudentId, s.FullName
                        FROM   Students s
                        INNER  JOIN Bookings b ON b.StudentId = s.StudentId
                        WHERE  b.TutorId = @T
                          AND  b.Status IN ('Confirmed','Completed','Approved')
                        ORDER  BY s.FullName", c);
                    q.Parameters.AddWithValue("@T", TID);

                    DataTable dt = new DataTable();
                    dt.Load(q.ExecuteReader());

                    // Fallback — all students
                    if (dt.Rows.Count == 0)
                    {
                        dt.Clear();
                        SqlCommand q2 = new SqlCommand(
                            "SELECT StudentId, FullName FROM Students ORDER BY FullName", c);
                        dt.Load(q2.ExecuteReader());
                    }

                    ddlS.DataSource = dt;
                    ddlS.DataTextField = "FullName";
                    ddlS.DataValueField = "StudentId";
                    ddlS.DataBind();
                    ddlS.Items.Insert(0, new ListItem("-- Select Student --", ""));
                }
            }
            catch (Exception ex)
            {
                Msg("er", "Could not load students: " + ex.Message);
                if (ddlS.Items.Count == 0)
                    ddlS.Items.Insert(0, new ListItem("-- Select Student --", ""));
            }
        }

        // ─────────────────────────────────────────────
        // Load assignments list
        // ─────────────────────────────────────────────
        private void LoadList()
        {
            try
            {
                using (SqlConnection c = new SqlConnection(CS))
                using (SqlCommand q = new SqlCommand(@"
                    SELECT sa.Id,
                           sa.Title,
                           sa.DueDate,
                           s.FullName  AS Student,
                           sa.StudentId,
                           sub.FilePath,
                           sub.SubmittedAt,
                           sub.Grade,
                           CASE
                             WHEN sub.SubmittedAt IS NOT NULL
                                  THEN 'Submitted'
                             WHEN sa.DueDate < CAST(GETDATE() AS DATE)
                                  THEN 'Overdue'
                             WHEN sa.DueDate <= CAST(DATEADD(day,3,GETDATE()) AS DATE)
                                  THEN 'Due Soon'
                             ELSE 'Pending'
                           END AS Status
                    FROM   StudentAssignments sa
                    INNER  JOIN Students s
                           ON s.StudentId = sa.StudentId
                    LEFT   JOIN AssignmentSubmissions sub
                           ON sub.AssignmentId = sa.Id
                          AND sub.StudentId    = sa.StudentId
                    WHERE  sa.AssignedBy = @T
                    ORDER  BY sa.DueDate ASC", c))
                {
                    q.Parameters.AddWithValue("@T", TID);
                    c.Open();

                    DataTable dt = new DataTable();
                    dt.Load(q.ExecuteReader());

                    rpt.DataSource = dt;
                    rpt.DataBind();
                    pnlEmpty.Visible = dt.Rows.Count == 0;
                    rpt.Visible = dt.Rows.Count > 0;
                }
            }
            catch (Exception ex) { Msg("er", "Load error: " + ex.Message); }
        }

        // ─────────────────────────────────────────────
        // Create assignment
        // ─────────────────────────────────────────────
        protected void btnCreate_Click(object sender, EventArgs e)
        {
            string title = txtTitle.Text.Trim();
            string sv = ddlS.SelectedValue;
            string desc = txtDesc.Text.Trim();
            string dls = txtDL.Text.Trim();
            string resL = txtResLink.Text.Trim();
            string resT = txtResTitle.Text.Trim();

            if (string.IsNullOrWhiteSpace(title)) { Msg("er", "Title is required."); return; }
            if (string.IsNullOrWhiteSpace(sv)) { Msg("er", "Please select a student."); return; }
            if (string.IsNullOrWhiteSpace(desc)) { Msg("er", "Instructions are required."); return; }
            if (string.IsNullOrWhiteSpace(dls)) { Msg("er", "Please set a deadline."); return; }

            if (!DateTime.TryParse(dls, out DateTime dl))
            { Msg("er", "Invalid date."); return; }
            if (dl.Date < DateTime.Today)
            { Msg("er", "Deadline cannot be in the past."); return; }

            if (!int.TryParse(sv, out int sid))
            { Msg("er", "Invalid student."); return; }

            if (!string.IsNullOrWhiteSpace(resL) &&
                !resL.StartsWith("http", StringComparison.OrdinalIgnoreCase))
            { Msg("er", "Resource URL must start with http://"); return; }

            // Handle file upload
            string fp = null;
            if (fuFile.HasFile)
            {
                string ext = Path.GetExtension(fuFile.FileName).ToLower();
                if (ext != ".pdf" && ext != ".docx" && ext != ".xlsx")
                { Msg("er", "PDF/DOCX/XLSX only."); return; }
                if (fuFile.PostedFile.ContentLength > 10485760)
                { Msg("er", "Max 10 MB."); return; }

                string folder = Server.MapPath("~/Resources/");
                if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);
                string fn = TID + "_" + sid + "_" + DateTime.Now.ToString("yyyyMMddHHmmss") + ext;
                fuFile.SaveAs(Path.Combine(folder, fn));
                fp = "~/Resources/" + fn;
            }

            try
            {
                using (SqlConnection c = new SqlConnection(CS))
                {
                    c.Open();

                    using (SqlCommand q = new SqlCommand(@"
                        INSERT INTO StudentAssignments
                               (StudentId, Title, Description,
                                DueDate, AssignedBy, AssignedDate)
                        VALUES (@S, @T, @D, @DL, @AB, @AD)", c))
                    {
                        q.Parameters.AddWithValue("@S", sid);
                        q.Parameters.AddWithValue("@T", title);
                        q.Parameters.AddWithValue("@D", desc);
                        q.Parameters.AddWithValue("@DL", dl.Date);
                        q.Parameters.AddWithValue("@AB", TID);
                        q.Parameters.AddWithValue("@AD", DateTime.Now);
                        q.ExecuteNonQuery();
                    }

                    if (!string.IsNullOrWhiteSpace(resL) || fp != null)
                    {
                        using (SqlCommand r = new SqlCommand(@"
                            INSERT INTO StudentResources
                                   (StudentId, Title, ResourceLink, AssignedBy, AssignedDate)
                            VALUES (@S, @T, @RL, @AB, @AD)", c))
                        {
                            r.Parameters.AddWithValue("@S", sid);
                            r.Parameters.AddWithValue("@T",
                                string.IsNullOrWhiteSpace(resT) ? title : resT);
                            r.Parameters.AddWithValue("@RL",
                                string.IsNullOrWhiteSpace(resL)
                                    ? (object)DBNull.Value : (object)resL);
                            r.Parameters.AddWithValue("@AB", TID);
                            r.Parameters.AddWithValue("@AD", DateTime.Now);
                            r.ExecuteNonQuery();
                        }
                    }

                    using (SqlCommand n = new SqlCommand(@"
                        INSERT INTO Notifications
                               (StudentId, TutorId, Message, IsRead, CreatedAt)
                        VALUES (@S, @T, @M, 0, GETDATE())", c))
                    {
                        n.Parameters.AddWithValue("@S", sid);
                        n.Parameters.AddWithValue("@T", TID);
                        n.Parameters.AddWithValue("@M",
                            "New assignment: \"" + title + "\" due "
                            + dl.ToString("MMM dd, yyyy"));
                        n.ExecuteNonQuery();
                    }
                }

                Msg("ok", "Assignment created successfully! Due: " + dl.ToString("MMM dd, yyyy"));

                txtTitle.Text = txtDesc.Text = txtDL.Text =
                txtResTitle.Text = txtResLink.Text = string.Empty;
                ddlS.SelectedIndex = ddlSubj.SelectedIndex = 0;
                LoadList();
            }
            catch (Exception ex) { Msg("er", "DB Error: " + ex.Message); }
        }

        // ─────────────────────────────────────────────
        // Repeater commands
        // ─────────────────────────────────────────────
        protected void rpt_Command(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Grade")
            {
                string[] p = e.CommandArgument.ToString().Split('|');
                hfA.Value = p[0];
                hfS.Value = p[1];
                pnlGrade.Visible = true;
                LoadList();
            }
            else if (e.CommandName == "ViewPdf")
            {
                Response.Redirect(ResolveUrl(e.CommandArgument.ToString()));
            }
        }

        // ─────────────────────────────────────────────
        // Save grade
        // ─────────────────────────────────────────────
        protected void btnGrade_Click(object sender, EventArgs e)
        {
            string grade = txtGrade.Text.Trim();
            if (string.IsNullOrWhiteSpace(grade)) { Msg("er", "Enter a grade."); return; }

            try
            {
                using (SqlConnection c = new SqlConnection(CS))
                using (SqlCommand q = new SqlCommand(@"
                    UPDATE AssignmentSubmissions
                    SET    Grade = @G
                    WHERE  AssignmentId = @A AND StudentId = @S", c))
                {
                    q.Parameters.AddWithValue("@G", grade);
                    q.Parameters.AddWithValue("@A", Convert.ToInt32(hfA.Value));
                    q.Parameters.AddWithValue("@S", Convert.ToInt32(hfS.Value));
                    c.Open();
                    q.ExecuteNonQuery();
                }

                txtGrade.Text = string.Empty;
                pnlGrade.Visible = false;
                Msg("ok", "Grade saved successfully.");
                LoadList();
            }
            catch (Exception ex) { Msg("er", ex.Message); }
        }

        protected void btnCancelGrade_Click(object sender, EventArgs e)
        {
            pnlGrade.Visible = false;
            txtGrade.Text = string.Empty;
            LoadList();
        }

        // ─────────────────────────────────────────────
        // Helpers
        // ─────────────────────────────────────────────
        protected string GetBadge(string s)
        {
            if (s == "Submitted")
                return "background:#D1FAE5;color:#065F46;border:1px solid #A7F3D0";
            if (s == "Overdue")
                return "background:#FEE2E2;color:#991B1B;border:1px solid #FECACA";
            if (s == "Due Soon")
                return "background:#FEF3C7;color:#B45309;border:1px solid #FDE68A";
            return "background:#EEF2FF;color:#3730A3;border:1px solid #C7D2FE";
        }

        protected string GetStripeColor(string s)
        {
            if (s == "Submitted") return "linear-gradient(90deg,#10B981,#34D399)";
            if (s == "Overdue") return "linear-gradient(90deg,#EF4444,#F87171)";
            if (s == "Due Soon") return "linear-gradient(90deg,#F59E0B,#FCD34D)";
            return "linear-gradient(90deg,#6366F1,#818CF8)";
        }

        protected string GetDlColor(object d, string s)
        {
            if (s == "Submitted") return "#059669";
            if (d == DBNull.Value) return "#64748B";
            int days = (Convert.ToDateTime(d).Date - DateTime.Today).Days;
            return days < 0 ? "#DC2626" : days <= 3 ? "#D97706" : "#334155";
        }

        private void Msg(string t, string m)
        {
            pnlMsg.Visible = true;
            bool ok = t == "ok";
            string ic = ok
                ? "<i class='fas fa-circle-check' style='flex-shrink:0'></i>"
                : "<i class='fas fa-circle-exclamation' style='flex-shrink:0'></i>";
            ltlMsg.Text = "<div class='" + (ok ? "ok" : "er") + "'>"
                + ic + "<span>" + HttpUtility.HtmlEncode(m) + "</span></div>";
        }
    }
}