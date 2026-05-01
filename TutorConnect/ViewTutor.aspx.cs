using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TutorConnect
{
    public partial class ViewTutor : Page
    {
        private static string CS =>
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        private int TutorId
        {
            get
            {
                if (int.TryParse(Request.QueryString["TutorID"], out int id))
                    return id;
                return 0;
            }
        }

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
                Response.Redirect("StudentLogin.aspx?ReturnUrl=" +
                    Server.UrlEncode(Request.RawUrl));
                return;
            }

            if (TutorId == 0)
            {
                Response.Redirect("FindTutors.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadTutorProfile();
                LoadSimilarTutors();
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // 1. Load Main Profile
        // ═══════════════════════════════════════════════════════════════
        private void LoadTutorProfile()
        {
            const string sql = @"
                SELECT  t.TutorId,
                        t.FullName,
                        t.Qualification,
                        t.ExperienceYears,
                        t.AboutMe,
                        t.PricePerHour,
                        t.Subject1,
                        t.Subject2,
                        t.Rating,
                        t.Facebook,
                        t.Instagram,
                        t.Twitter,
                        t.YouTube,
                        t.ProfileImage,
                        t.Video,
                        (SELECT COUNT(*) FROM Bookings b
                         WHERE  b.TutorId = t.TutorId
                           AND  b.Status  = 'Completed') AS SessionCount
                FROM    Tutors t
                WHERE   t.TutorId = @TutorId";

            using (var con = new SqlConnection(CS))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@TutorId", TutorId);
                con.Open();

                using (var dr = cmd.ExecuteReader())
                {
                    if (!dr.Read())
                    {
                        Response.Redirect("FindTutors.aspx");
                        return;
                    }

                    string fullName = dr["FullName"].ToString();
                    string[] parts = fullName.Trim().Split(' ');
                    string firstName = parts[0];

                    string qual = dr["Qualification"].ToString();
                    int exp = Convert.ToInt32(dr["ExperienceYears"]);
                    string about = dr["AboutMe"] == DBNull.Value ? "" : dr["AboutMe"].ToString();
                    decimal price = Convert.ToDecimal(dr["PricePerHour"]);
                    string subj1 = dr["Subject1"] == DBNull.Value ? "" : dr["Subject1"].ToString();
                    string subj2 = dr["Subject2"] == DBNull.Value ? "" : dr["Subject2"].ToString();
                    int sessions = Convert.ToInt32(dr["SessionCount"]);

                    string ratingStr = dr["Rating"] == DBNull.Value
                        ? "New"
                        : Convert.ToDecimal(dr["Rating"]).ToString("F1");

                    // ── Page meta ──────────────────────────────────────
                    litPageTitle.Text = Server.HtmlEncode(fullName);
                    lblBreadcrumb.Text = Server.HtmlEncode(fullName);

                    // ── Hero ───────────────────────────────────────────
                    lblFullName.Text = Server.HtmlEncode(fullName);
                    lblFirstName.Text = Server.HtmlEncode(firstName);
                    lblCTAName.Text = Server.HtmlEncode(firstName);
                    lblQualification.Text = Server.HtmlEncode(qual);
                    lblExperience.Text = exp + (exp == 1 ? " Year" : " Years") + " Experience";
                    lblRating.Text = ratingStr;
                    lblSessions.Text = sessions.ToString();
                    lblPrice.Text = price.ToString("N0");

                    // ── About ──────────────────────────────────────────
                    lblAboutMe.Text = Server.HtmlEncode(about);
                    lblQualDetail.Text = Server.HtmlEncode(qual);
                    lblExpDetail.Text = exp + (exp == 1 ? " Year" : " Years");
                    lblSubject1.Text = string.IsNullOrWhiteSpace(subj1) ? "—" : Server.HtmlEncode(subj1);
                    lblSubject2.Text = string.IsNullOrWhiteSpace(subj2) ? "—" : Server.HtmlEncode(subj2);

                    // ── Sidebar ────────────────────────────────────────
                    lblPriceCard.Text = price.ToString("N0");
                    lblTrustPrice.Text = price.ToString("N0");
                    lblTrustRating.Text = ratingStr;

                    lnkBook.NavigateUrl = "StudentBooking.aspx?TutorID=" + TutorId;
                    lnkMsg.NavigateUrl = "StudentSession.aspx?TutorID=" + TutorId;
                    lnkCTABook.NavigateUrl = "StudentBooking.aspx?TutorID=" + TutorId;

                    // ── Subject chips ──────────────────────────────────
                    var chips = new StringBuilder();
                    if (!string.IsNullOrWhiteSpace(subj1))
                        chips.AppendFormat("<span class=\"chip\">{0}</span>",
                            Server.HtmlEncode(subj1));
                    if (!string.IsNullOrWhiteSpace(subj2))
                        chips.AppendFormat("<span class=\"chip\">{0}</span>",
                            Server.HtmlEncode(subj2));
                    litSubjectChips.Text = chips.ToString();

                    // ── ProfileImage — varbinary → base64 data URI ─────
                    string fallbackImg = ResolveUrl("~/Assets/default-tutor.png");
                    string imgSrc = fallbackImg;

                    try
                    {
                        if (dr["ProfileImage"] != DBNull.Value)
                        {
                            byte[] imgBytes = (byte[])dr["ProfileImage"];
                            if (imgBytes.Length > 0)
                                imgSrc = "data:image/jpeg;base64," +
                                         Convert.ToBase64String(imgBytes);
                        }
                    }
                    catch { imgSrc = fallbackImg; }

                    bool hasRealImg = imgSrc != fallbackImg;
                    if (hasRealImg)
                        litAvatar.Text = string.Format(
                            "<img src=\"{0}\" alt=\"{1}\" class=\"tav\" />",
                            imgSrc, Server.HtmlEncode(fullName));
                    else
                        litAvatar.Text = string.Format(
                            "<div class=\"tav-i\">{0}</div>",
                            GetInitials(fullName));

                    // ── Social links ───────────────────────────────────
                    BuildSocialLinks(
                        dr["Facebook"] == DBNull.Value ? "" : dr["Facebook"].ToString(),
                        dr["Instagram"] == DBNull.Value ? "" : dr["Instagram"].ToString(),
                        dr["Twitter"] == DBNull.Value ? "" : dr["Twitter"].ToString(),
                        dr["YouTube"] == DBNull.Value ? "" : dr["YouTube"].ToString());

                    // ── Video — varbinary → base64 data URI ────────────
                    try
                    {
                        if (dr["Video"] != DBNull.Value)
                        {
                            byte[] vidBytes = (byte[])dr["Video"];
                            if (vidBytes.Length > 0)
                            {
                                string vidSrc = "data:video/mp4;base64," +
                                                Convert.ToBase64String(vidBytes);
                                pnlVideo.Visible = true;
                                pnlNoVideo.Visible = false;
                                litVideo.Text = string.Format(
                                    "<video controls style=\"width:100%;height:100%;" +
                                    "object-fit:contain;display:block;\">" +
                                    "<source src=\"{0}\" type=\"video/mp4\" />" +
                                    "Your browser does not support video.</video>",
                                    vidSrc);
                            }
                            else
                            {
                                pnlVideo.Visible = false;
                                pnlNoVideo.Visible = true;
                            }
                        }
                        else
                        {
                            pnlVideo.Visible = false;
                            pnlNoVideo.Visible = true;
                        }
                    }
                    catch
                    {
                        pnlVideo.Visible = false;
                        pnlNoVideo.Visible = true;
                    }
                }
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // 2. Social Links
        // ═══════════════════════════════════════════════════════════════
        private void BuildSocialLinks(string fb, string ig,
                                      string tw, string yt)
        {
            bool any = !string.IsNullOrWhiteSpace(fb) ||
                       !string.IsNullOrWhiteSpace(ig) ||
                       !string.IsNullOrWhiteSpace(tw) ||
                       !string.IsNullOrWhiteSpace(yt);

            pnlSocial.Visible = any;
            if (!any) return;

            var sb = new StringBuilder();

            if (!string.IsNullOrWhiteSpace(fb))
                sb.AppendFormat(
                    "<a href='{0}' target='_blank' class='soc' " +
                    "style='background:#1877f2;'>" +
                    "<i class='fa-brands fa-facebook-f'></i></a>", fb);

            if (!string.IsNullOrWhiteSpace(tw))
                sb.AppendFormat(
                    "<a href='{0}' target='_blank' class='soc' " +
                    "style='background:#0EA5E9;'>" +
                    "<i class='fa-brands fa-x-twitter'></i></a>", tw);

            if (!string.IsNullOrWhiteSpace(ig))
                sb.AppendFormat(
                    "<a href='{0}' target='_blank' class='soc' " +
                    "style='background:linear-gradient(135deg,#EC4899,#F97316);'>" +
                    "<i class='fa-brands fa-instagram'></i></a>", ig);

            if (!string.IsNullOrWhiteSpace(yt))
                sb.AppendFormat(
                    "<a href='{0}' target='_blank' class='soc' " +
                    "style='background:#DC2626;'>" +
                    "<i class='fa-brands fa-youtube'></i></a>", yt);

            litSocial.Text = sb.ToString();
        }

        // ═══════════════════════════════════════════════════════════════
        // 3. Similar Tutors
        // ═══════════════════════════════════════════════════════════════
        private void LoadSimilarTutors()
        {
            const string sql = @"
                SELECT TOP 4
                       t.TutorId,
                       t.FullName,
                       t.Subject1,
                       t.Rating,
                       t.ProfileImage
                FROM   Tutors t
                WHERE  t.TutorId <> @TutorId
                  AND  (
                        t.Subject1 IN (SELECT Subject1 FROM Tutors WHERE TutorId = @TutorId)
                     OR t.Subject1 IN (SELECT Subject2 FROM Tutors WHERE TutorId = @TutorId)
                     OR t.Subject2 IN (SELECT Subject1 FROM Tutors WHERE TutorId = @TutorId)
                     OR t.Subject2 IN (SELECT Subject2 FROM Tutors WHERE TutorId = @TutorId)
                       )
                ORDER  BY ISNULL(t.Rating, 0) DESC";

            var dt = new DataTable();
            using (var con = new SqlConnection(CS))
            using (var da = new SqlDataAdapter(sql, con))
            {
                da.SelectCommand.Parameters.AddWithValue("@TutorId", TutorId);
                da.Fill(dt);
            }

            // ── varbinary → base64 for each similar tutor ──────────────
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
                    else
                    {
                        row["ProfileImageSrc"] = fallback;
                    }
                }
                catch
                {
                    row["ProfileImageSrc"] = fallback;
                }
            }

            if (dt.Rows.Count == 0)
            {
                pnlNoSimilar.Visible = true;
                rptSimilar.DataSource = null;
                rptSimilar.DataBind();
                return;
            }

            pnlNoSimilar.Visible = false;
            rptSimilar.DataSource = dt;
            rptSimilar.DataBind();
        }

        // ═══════════════════════════════════════════════════════════════
        // 4. Similar Tutor ItemDataBound
        // ═══════════════════════════════════════════════════════════════
        protected void rptSimilar_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item &&
                e.Item.ItemType != ListItemType.AlternatingItem) return;

            var row = (DataRowView)e.Item.DataItem;
            var lit = (Literal)e.Item.FindControl("litSimAvatar");
            string name = row["FullName"].ToString();
            string imgSrc = row["ProfileImageSrc"].ToString();
            string fallback = ResolveUrl("~/Assets/default-tutor.png");
            bool hasImg = imgSrc != fallback;

            if (hasImg)
                lit.Text = string.Format(
                    "<img src=\"{0}\" alt=\"{1}\" class=\"sim-av\" />",
                    imgSrc, Server.HtmlEncode(name));
            else
                lit.Text = string.Format(
                    "<div class=\"sim-av-i\">{0}</div>",
                    GetInitials(name));
        }

        // ═══════════════════════════════════════════════════════════════
        // Helper
        // ═══════════════════════════════════════════════════════════════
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