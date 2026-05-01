using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TutorConnect
{
    public partial class StudentProfile : Page
    {
        private static string CS =>
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        private int StudentId
        {
            get
            {
                if (Session["StudentId"] != null &&
                    int.TryParse(Session["StudentId"].ToString(), out int id)) return id;
                return 0;
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // Page Load
        // ═══════════════════════════════════════════════════════════════
        protected void Page_Load(object sender, EventArgs e)
        {
            if (StudentId == 0) { Response.Redirect("StudentLogin.aspx"); return; }
            if (!IsPostBack) LoadProfile();
        }

        // ═══════════════════════════════════════════════════════════════
        // Load Profile
        // ═══════════════════════════════════════════════════════════════
        private void LoadProfile()
        {
            const string sql = @"
                SELECT StudentId, FullName, Email, EducationLevel,
                       ProfileImage, Phone, CreatedAt
                FROM   Students WHERE StudentId = @StudentId";

            using (var con = new SqlConnection(CS))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@StudentId", StudentId);
                con.Open();
                using (var dr = cmd.ExecuteReader())
                {
                    if (!dr.Read()) { Response.Redirect("StudentLogin.aspx"); return; }

                    string name = dr["FullName"].ToString();
                    string email = dr["Email"].ToString();
                    string edu = dr["EducationLevel"] == DBNull.Value ? "" : dr["EducationLevel"].ToString();
                    string phone = dr["Phone"] == DBNull.Value ? "" : dr["Phone"].ToString();
                    var joined = Convert.ToDateTime(dr["CreatedAt"]);

                    // ── Header ─────────────────────────────────────────
                    lblName.Text = Server.HtmlEncode(name);
                    lblEmail.Text = Server.HtmlEncode(email);
                    lblMember.Text = joined.ToString("MMMM yyyy");

                    // ── Detail display ─────────────────────────────────
                    lblInfoName.Text = Server.HtmlEncode(name);
                    lblInfoPhone.Text = string.IsNullOrWhiteSpace(phone)
                        ? "Not provided" : Server.HtmlEncode(phone);
                    lblInfoEdu.Text = string.IsNullOrWhiteSpace(edu)
                        ? "Not specified" : Server.HtmlEncode(edu);
                    lblInfoEmail.Text = Server.HtmlEncode(email);

                    // ── Edit form ──────────────────────────────────────
                    txtFullName.Text = name;
                    txtPhone.Text = phone;
                    txtEmail.Text = email;

                    if (!string.IsNullOrWhiteSpace(edu))
                    {
                        var item = ddlEducation.Items.FindByValue(edu);
                        if (item != null) item.Selected = true;
                    }

                    // ── Avatar — varbinary → base64 data URI ───────────
                    string fallback = ResolveUrl("~/Assets/default-student.png");
                    string imgSrc = fallback;

                    try
                    {
                        if (dr["ProfileImage"] != DBNull.Value)
                        {
                            byte[] bytes = (byte[])dr["ProfileImage"];
                            if (bytes.Length > 0)
                                imgSrc = "data:image/jpeg;base64," +
                                         Convert.ToBase64String(bytes);
                        }
                    }
                    catch
                    {
                        imgSrc = fallback;
                    }

                    if (imgSrc != fallback)
                    {
                        litAvatar.Text = string.Format(
                            "<img src=\"{0}\" alt=\"{1}\" class=\"pav\" />",
                            imgSrc, Server.HtmlEncode(name));
                    }
                    else
                    {
                        // Initials fallback
                        string[] parts = name.Split(' ');
                        string init = parts.Length >= 2
                            ? "" + parts[0][0] + parts[1][0]
                            : name.Length > 0 ? "" + name[0] : "S";
                        litAvatar.Text = string.Format(
                            "<div class=\"pav-i\">{0}</div>", init.ToUpper());
                    }
                }
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // Save Profile
        // ═══════════════════════════════════════════════════════════════
        protected void btnSave_Click(object sender, EventArgs e)
        {
            string fullName = txtFullName.Text.Trim();
            if (string.IsNullOrWhiteSpace(fullName))
            { ShowMsg("Full name cannot be empty.", false); return; }

            const string sql = @"
                UPDATE Students
                SET    FullName       = @FullName,
                       Phone          = @Phone,
                       EducationLevel = @EducationLevel,
                       UpdatedAt      = GETDATE()
                WHERE  StudentId = @StudentId";

            try
            {
                using (var con = new SqlConnection(CS))
                using (var cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@FullName", fullName);
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@EducationLevel", ddlEducation.SelectedValue);
                    cmd.Parameters.AddWithValue("@StudentId", StudentId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                Session["StudentName"] = fullName;
                ShowMsg("Profile updated successfully.", true);
                LoadProfile();
            }
            catch
            {
                ShowMsg("Could not save changes. Please try again.", false);
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // Message Helper
        // ═══════════════════════════════════════════════════════════════
        private void ShowMsg(string text, bool ok)
        {
            lblMsg.Text = (ok
                ? "<i class='fa-solid fa-check-circle' style='margin-right:6px;'></i>"
                : "<i class='fa-solid fa-circle-exclamation' style='margin-right:6px;'></i>")
                + text;
            lblMsg.CssClass = "msg " + (ok ? "msg-ok" : "msg-err");
            lblMsg.Visible = true;
        }
    }
}