using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TutorConnect
{
    public partial class Assignments : Page
    {
        protected int ProgressPercent { get; private set; }

        private string CS
        {
            get { return ConfigurationManager.ConnectionStrings["DB"].ConnectionString; }
        }
        private int SID
        {
            get { return Session["StudentId"] != null ? Convert.ToInt32(Session["StudentId"]) : 0; }
        }
        private string Filter
        {
            get { return ViewState["F"] != null ? ViewState["F"].ToString() : "All"; }
            set { ViewState["F"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (SID == 0) { Response.Redirect("StudentLogin.aspx?returnUrl=Assignments.aspx"); return; }
            var name = Session["StudentName"] != null ? Session["StudentName"].ToString() : "";
            ltlInitial.Text = name.Length > 0 ? name[0].ToString().ToUpper() : "S";
            ltlTerm.Text = "Term 2 · " + DateTime.Now.Year + " Academic Year";
            if (!IsPostBack) { LoadStats(); LoadAssignments("All"); }
        }

        private void LoadStats()
        {
            const string sql = @"
                SELECT COUNT(*) AS T,
                       SUM(CASE WHEN sub.SubmittedAt IS NULL
                                AND (sa.DueDate IS NULL OR sa.DueDate >= CAST(GETDATE() AS DATE))
                                THEN 1 ELSE 0 END) AS P,
                       SUM(CASE WHEN sub.SubmittedAt IS NOT NULL THEN 1 ELSE 0 END) AS D
                FROM   StudentAssignments sa
                LEFT   JOIN AssignmentSubmissions sub
                            ON sub.AssignmentId = sa.Id AND sub.StudentId = sa.StudentId
                WHERE  sa.StudentId = @S";

            using (SqlConnection c = new SqlConnection(CS))
            using (SqlCommand q = new SqlCommand(sql, c))
            {
                q.Parameters.AddWithValue("@S", SID);
                c.Open();
                using (SqlDataReader dr = q.ExecuteReader())
                {
                    if (!dr.Read()) return;
                    int t = dr["T"] == DBNull.Value ? 0 : Convert.ToInt32(dr["T"]);
                    int p = dr["P"] == DBNull.Value ? 0 : Convert.ToInt32(dr["P"]);
                    int d = dr["D"] == DBNull.Value ? 0 : Convert.ToInt32(dr["D"]);
                    ltlTotal.Text = t.ToString();
                    ltlPending.Text = p.ToString();
                    ltlDone.Text = d.ToString();
                    ProgressPercent = t > 0 ? (int)Math.Round((double)d / t * 100) : 0;
                    ltlPercent.Text = ProgressPercent.ToString();
                }
            }
        }

        private void LoadAssignments(string filter)
        {
            Filter = filter;
            var sb = new StringBuilder(@"
                SELECT sa.Id AS AssignmentId, sa.Title, sa.Description,
                       sa.DueDate, sa.AssignedDate AS CreatedAt,
                       t.FullName AS TutorName,
                       ISNULL(t.Subject1,'General') AS Subject,
                       sub.SubmittedAt, sub.FilePath, sub.Grade,
                       ISNULL((SELECT COUNT(*) FROM StudentResources r WHERE r.StudentId=sa.StudentId),0) AS ResourcesCount,
                       CASE WHEN sub.SubmittedAt IS NOT NULL                             THEN 'Completed'
                            WHEN sa.DueDate < CAST(GETDATE() AS DATE)                   THEN 'Overdue'
                            WHEN sa.DueDate <= CAST(DATEADD(day,3,GETDATE()) AS DATE)   THEN 'Pending'
                            ELSE 'Upcoming' END AS AssignmentStatus
                FROM   StudentAssignments sa
                INNER  JOIN Tutors t ON t.TutorId = sa.AssignedBy
                LEFT   JOIN AssignmentSubmissions sub
                            ON sub.AssignmentId = sa.Id AND sub.StudentId = sa.StudentId
                WHERE  sa.StudentId = @S");

            if (filter == "Pending")
                sb.Append(" AND sub.SubmittedAt IS NULL AND (sa.DueDate IS NULL OR sa.DueDate >= CAST(GETDATE() AS DATE)) AND sa.DueDate <= CAST(DATEADD(day,3,GETDATE()) AS DATE)");
            else if (filter == "Upcoming")
                sb.Append(" AND sub.SubmittedAt IS NULL AND (sa.DueDate IS NULL OR sa.DueDate > CAST(DATEADD(day,3,GETDATE()) AS DATE))");
            else if (filter == "Completed")
                sb.Append(" AND sub.SubmittedAt IS NOT NULL");

            sb.Append(" ORDER BY sa.DueDate ASC, sa.AssignedDate DESC");

            using (SqlConnection c = new SqlConnection(CS))
            using (SqlCommand q = new SqlCommand(sb.ToString(), c))
            {
                q.Parameters.AddWithValue("@S", SID);
                c.Open();
                DataTable dt = new DataTable();
                dt.Load(q.ExecuteReader());
                pnlEmpty.Visible = dt.Rows.Count == 0;
                rptAssignments.Visible = dt.Rows.Count > 0;
                if (dt.Rows.Count > 0) { rptAssignments.DataSource = dt; rptAssignments.DataBind(); }
            }

            const string ON = "shrink-0 px-4 py-2 rounded-full text-xs font-semibold tab-on  transition-all";
            const string OFF = "shrink-0 px-4 py-2 rounded-full text-xs font-semibold tab-off transition-all";
            btnTabAll.CssClass = filter == "All" ? ON : OFF;
            btnTabPending.CssClass = filter == "Pending" ? ON : OFF;
            btnTabUpcoming.CssClass = filter == "Upcoming" ? ON : OFF;
            btnTabCompleted.CssClass = filter == "Completed" ? ON : OFF;
        }

        protected void FilterTab_Command(object sender, CommandEventArgs e)
        { LoadStats(); LoadAssignments(e.CommandArgument.ToString()); }

        protected void rptAssignments_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (!int.TryParse(e.CommandArgument.ToString(), out int id)) return;
            switch (e.CommandName)
            {
                case "Submit": OpenSubmit(id); break;
                case "Details": OpenDetail(id); break;
                case "Resources": OpenDetail(id); break;
            }
        }

        private void OpenSubmit(int id)
        {
            using (SqlConnection c = new SqlConnection(CS))
            using (SqlCommand q = new SqlCommand(
                "SELECT Title,Description,DueDate FROM StudentAssignments WHERE Id=@I AND StudentId=@S", c))
            {
                q.Parameters.AddWithValue("@I", id);
                q.Parameters.AddWithValue("@S", SID);
                c.Open();
                using (SqlDataReader dr = q.ExecuteReader())
                {
                    if (!dr.Read()) return;
                    hfSubmitId.Value = id.ToString();
                    ltlSubmitTitle.Text = dr["Title"].ToString();
                    string desc = dr["Description"] != DBNull.Value ? dr["Description"].ToString() : "";
                    ltlInstructions.Text = string.IsNullOrEmpty(desc)
                        ? "Complete and upload your work as a PDF."
                        : HttpUtility.HtmlEncode(desc);
                    pnlDlWarn.Visible = false;
                    if (dr["DueDate"] != DBNull.Value)
                    {
                        var due = Convert.ToDateTime(dr["DueDate"]);
                        int days = (due.Date - DateTime.Today).Days;
                        if (days < 0) { pnlDlWarn.Visible = true; ltlDlWarn.Text = "Overdue by " + Math.Abs(days) + " day(s). Submit immediately."; }
                        else if (days <= 2) { pnlDlWarn.Visible = true; ltlDlWarn.Text = days == 0 ? "Due TODAY!" : "Due in " + days + " day(s) — " + due.ToString("MMM dd, yyyy"); }
                    }
                    txtNotes.Text = "";
                    pnlSubmit.Visible = true;
                }
            }
            LoadStats(); LoadAssignments(Filter);
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            if (!int.TryParse(hfSubmitId.Value, out int id) || id == 0) { Msg("er", "Invalid assignment."); return; }
            if (!fuPdf.HasFile) { Msg("er", "Please upload a PDF."); pnlSubmit.Visible = true; LoadAssignments(Filter); return; }
            if (Path.GetExtension(fuPdf.FileName).ToLower() != ".pdf") { Msg("er", "PDF only."); pnlSubmit.Visible = true; LoadAssignments(Filter); return; }
            if (fuPdf.PostedFile.ContentLength > 10485760) { Msg("er", "Max 10 MB."); pnlSubmit.Visible = true; LoadAssignments(Filter); return; }

            try
            {
                string folder = Server.MapPath("~/Uploads/Assignments/");
                if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);
                string fn = SID + "_" + id + "_" + DateTime.Now.ToString("yyyyMMddHHmmss") + ".pdf";
                string path = System.IO.Path.Combine(folder, fn);
                fuPdf.SaveAs(path);

                const string sql = @"
                    IF EXISTS(SELECT 1 FROM AssignmentSubmissions WHERE AssignmentId=@I AND StudentId=@S)
                        UPDATE AssignmentSubmissions SET FilePath=@F,SubmittedAt=GETDATE() WHERE AssignmentId=@I AND StudentId=@S
                    ELSE
                        INSERT INTO AssignmentSubmissions(AssignmentId,StudentId,FilePath,SubmittedAt) VALUES(@I,@S,@F,GETDATE())";

                using (SqlConnection c = new SqlConnection(CS))
                using (SqlCommand q = new SqlCommand(sql, c))
                {
                    q.Parameters.AddWithValue("@F", "~/Uploads/Assignments/" + fn);
                    q.Parameters.AddWithValue("@I", id);
                    q.Parameters.AddWithValue("@S", SID);
                    c.Open(); q.ExecuteNonQuery();
                }

                const string notif = "INSERT INTO Notifications(StudentId,TutorId,Message,IsRead,CreatedAt) SELECT sa.StudentId,sa.AssignedBy,'Assignment submitted by student',0,GETDATE() FROM StudentAssignments sa WHERE sa.Id=@I";
                using (SqlConnection c = new SqlConnection(CS))
                using (SqlCommand q = new SqlCommand(notif, c))
                { q.Parameters.AddWithValue("@I", id); c.Open(); q.ExecuteNonQuery(); }

                Msg("ok", "Assignment submitted successfully! Your tutor has been notified.");
            }
            catch (Exception ex) { Msg("er", "Upload failed: " + ex.Message); pnlSubmit.Visible = true; }

            pnlSubmit.Visible = false; LoadStats(); LoadAssignments(Filter);
        }

        protected void btnCloseSubmit_Click(object sender, EventArgs e)
        { pnlSubmit.Visible = false; LoadStats(); LoadAssignments(Filter); }

        private void OpenDetail(int id)
        {
            const string sql = @"
                SELECT sa.Title, sa.Description, sa.DueDate, sa.AssignedDate AS CreatedAt,
                       t.FullName AS TutorName, ISNULL(t.Subject1,'General') AS Subject,
                       sub.SubmittedAt, sub.Grade,
                       CASE WHEN sub.SubmittedAt IS NOT NULL                             THEN 'Completed'
                            WHEN sa.DueDate < CAST(GETDATE() AS DATE)                   THEN 'Overdue'
                            WHEN sa.DueDate <= CAST(DATEADD(day,3,GETDATE()) AS DATE)   THEN 'Pending'
                            ELSE 'Upcoming' END AS AssignmentStatus
                FROM   StudentAssignments sa
                INNER  JOIN Tutors t ON t.TutorId = sa.AssignedBy
                LEFT   JOIN AssignmentSubmissions sub ON sub.AssignmentId = sa.Id AND sub.StudentId = sa.StudentId
                WHERE  sa.Id = @I AND sa.StudentId = @S";

            using (SqlConnection c = new SqlConnection(CS))
            using (SqlCommand q = new SqlCommand(sql, c))
            {
                q.Parameters.AddWithValue("@I", id);
                q.Parameters.AddWithValue("@S", SID);
                c.Open();
                using (SqlDataReader dr = q.ExecuteReader())
                {
                    if (!dr.Read()) return;
                    string status = dr["AssignmentStatus"].ToString();
                    string tutor = dr["TutorName"].ToString();
                    string subj = dr["Subject"].ToString();
                    string title = dr["Title"].ToString();
                    string desc = dr["Description"] != DBNull.Value ? dr["Description"].ToString() : "";
                    string due = dr["DueDate"] != DBNull.Value ? Convert.ToDateTime(dr["DueDate"]).ToString("MMMM dd, yyyy") : "No deadline";
                    string assigned = Convert.ToDateTime(dr["CreatedAt"]).ToString("MMMM dd, yyyy");
                    string submitted = dr["SubmittedAt"] != DBNull.Value ? Convert.ToDateTime(dr["SubmittedAt"]).ToString("MMM dd, yyyy 'at' hh:mm tt") : null;
                    string grade = dr["Grade"] != DBNull.Value ? dr["Grade"].ToString() : null;
                    string dlStyle = status == "Overdue" ? "color:#E11D48;font-weight:600" : "color:#1E293B;font-weight:600";

                    var s = new StringBuilder();
                    s.Append("<div style='display:flex;flex-direction:column;gap:16px'>");
                    s.Append("<div style='display:flex;align-items:flex-start;justify-content:space-between;gap:12px'><h3 style='font-size:15px;font-weight:600;color:#1E293B;flex:1'>" + HttpUtility.HtmlEncode(title) + "</h3><span class='" + GetStatusBadge(status) + "' style='font-size:10px;font-weight:600;padding:4px 10px;border-radius:999px;white-space:nowrap'>" + status.ToUpper() + "</span></div>");
                    s.Append("<span class='" + GetSubjectChip(subj) + "' style='font-size:11px;font-weight:600;padding:4px 12px;border-radius:999px;display:inline-block'>" + HttpUtility.HtmlEncode(subj) + "</span>");
                    s.Append("<div style='display:flex;align-items:center;gap:10px'><div style='width:34px;height:34px;border-radius:50%;background:linear-gradient(135deg,#1B3C53,#456882);display:flex;align-items:center;justify-content:center;color:#fff;font-weight:600;font-size:13px'>" + (tutor.Length > 0 ? tutor[0].ToString().ToUpper() : "T") + "</div><div><p style='font-size:11px;color:#94A3B8;margin:0'>Tutor</p><p style='font-size:12px;font-weight:600;color:#1E293B;margin:0'>" + HttpUtility.HtmlEncode(tutor) + "</p></div></div>");
                    s.Append("<div style='display:grid;grid-template-columns:1fr 1fr;gap:12px;background:#F8FAFC;border-radius:12px;padding:14px'><div><p style='font-size:10px;color:#94A3B8;text-transform:uppercase;margin:0 0 4px'>Assigned</p><p style='font-size:13px;font-weight:600;color:#1E293B;margin:0'>" + assigned + "</p></div><div><p style='font-size:10px;color:#94A3B8;text-transform:uppercase;margin:0 0 4px'>Deadline</p><p style='font-size:13px;" + dlStyle + ";margin:0'>" + due + "</p></div></div>");
                    if (!string.IsNullOrEmpty(desc))
                        s.Append("<div style='background:#FFFBEB;border:1px solid #FDE68A;border-radius:12px;padding:14px'><p style='font-size:13px;color:#1E293B;line-height:1.6;margin:0'>" + HttpUtility.HtmlEncode(desc) + "</p></div>");
                    if (grade != null)
                        s.Append("<div style='background:#ECFDF5;border:1px solid #A7F3D0;border-radius:12px;padding:12px 14px;display:flex;align-items:center;gap:8px'><svg width='16' height='16' fill='none' stroke='#059669' stroke-width='2' stroke-linecap='round' stroke-linejoin='round' viewBox='0 0 24 24'><circle cx='12' cy='8' r='6'/><path d='M15.477 12.89L17 22l-5-3-5 3 1.523-9.11'/></svg><p style='font-size:13px;font-weight:600;color:#065F46;margin:0'>Grade: " + HttpUtility.HtmlEncode(grade) + "</p></div>");
                    if (submitted != null)
                        s.Append("<div style='background:#ECFDF5;border:1px solid #A7F3D0;border-radius:12px;padding:14px;display:flex;align-items:center;gap:10px'><svg width='18' height='18' fill='none' stroke='#059669' stroke-width='2' stroke-linecap='round' stroke-linejoin='round' viewBox='0 0 24 24'><path d='M22 11.08V12a10 10 0 1 1-5.93-9.14'/><polyline points='22 4 12 14.01 9 11.01'/></svg><div><p style='font-size:13px;font-weight:600;color:#065F46;margin:0'>Submitted</p><p style='font-size:11px;color:#059669;margin:2px 0 0'>" + submitted + "</p></div></div>");
                    s.Append("</div>");
                    ltlDetailContent.Text = s.ToString();
                    pnlDetail.Visible = true;
                }
            }
            LoadStats(); LoadAssignments(Filter);
        }

        protected void btnCloseDetail_Click(object sender, EventArgs e)
        { pnlDetail.Visible = false; LoadStats(); LoadAssignments(Filter); }

        private void Msg(string t, string m)
        {
            pnlMsg.Visible = true;
            bool ok = t == "ok";
            string icon = ok
                ? "<svg width='15' height='15' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round' viewBox='0 0 24 24'><path d='M22 11.08V12a10 10 0 1 1-5.93-9.14'/><polyline points='22 4 12 14.01 9 11.01'/></svg>"
                : "<svg width='15' height='15' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10'/><line x1='15' y1='9' x2='9' y2='15'/><line x1='9' y1='9' x2='15' y2='15'/></svg>";
            ltlMsg.Text = "<div class='" + (ok ? "ok" : "er") + "'>" + icon + "<span>" + HttpUtility.HtmlEncode(m) + "</span></div>";
        }

        protected string GetStatusBadge(string s)
        {
            if (s == "Pending") return "badge-pending";
            if (s == "Upcoming") return "badge-upcoming";
            if (s == "Completed") return "badge-completed";
            if (s == "Overdue") return "badge-overdue";
            return "badge-upcoming";
        }

        protected string GetStatusIcon(string s)
        {
            if (s == "Completed") return "<svg width='11' height='11' fill='none' stroke='currentColor' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round' viewBox='0 0 24 24' style='display:inline;vertical-align:middle;margin-right:3px'><polyline points='20 6 9 17 4 12'/></svg>";
            if (s == "Overdue") return "<svg width='11' height='11' fill='none' stroke='currentColor' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round' viewBox='0 0 24 24' style='display:inline;vertical-align:middle;margin-right:3px'><circle cx='12' cy='12' r='10'/><line x1='12' y1='8' x2='12' y2='12'/><line x1='12' y1='16' x2='12.01' y2='16'/></svg>";
            if (s == "Pending") return "<svg width='11' height='11' fill='none' stroke='currentColor' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round' viewBox='0 0 24 24' style='display:inline;vertical-align:middle;margin-right:3px'><circle cx='12' cy='12' r='10'/><polyline points='12 6 12 12 16 14'/></svg>";
            return "<svg width='11' height='11' fill='none' stroke='currentColor' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round' viewBox='0 0 24 24' style='display:inline;vertical-align:middle;margin-right:3px'><circle cx='12' cy='12' r='10'/><line x1='12' y1='8' x2='12' y2='16'/><line x1='8' y1='12' x2='16' y2='12'/></svg>";
        }

        protected string GetSubjectChip(string s)
        {
            if (string.IsNullOrEmpty(s)) return "chip-default";
            string l = s.ToLower();
            if (l.Contains("math") || l.Contains("calculus") || l.Contains("algebra")) return "chip-math";
            if (l.Contains("english") || l.Contains("literature") || l.Contains("writing")) return "chip-english";
            if (l.Contains("science") || l.Contains("chemistry") || l.Contains("physics")
                                       || l.Contains("biology")) return "chip-science";
            if (l.Contains("history") || l.Contains("economics") || l.Contains("social")) return "chip-history";
            return "chip-default";
        }

        protected string GetDeadlineClass(object d, string s)
        {
            if (s == "Completed") return "text-green-600";
            if (d == DBNull.Value || d == null) return "text-gray-500";
            int days = (Convert.ToDateTime(d).Date - DateTime.Today).Days;
            return days < 0 ? "text-red-500" : days <= 2 ? "text-orange-500" : "text-gray-600";
        }
    }
}