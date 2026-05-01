using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TutorConnect
{
    public partial class FindTutors : Page
    {
        private readonly string _conn =
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        private const int PageSize = 6;

        private int CurrentPage
        {
            get { return ViewState["CurrentPage"] != null ? (int)ViewState["CurrentPage"] : 1; }
            set { ViewState["CurrentPage"] = value; }
        }

        // ═══════════════════════════════════════════════════════════════
        // Page Load
        // ═══════════════════════════════════════════════════════════════
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["StudentID"] == null)
            {
                Response.Redirect("StudentLogin.aspx");
                return;
            }
            if (!IsPostBack)
            {
                CurrentPage = 1;
                LoadTotalCount();
                LoadTutors();
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // Hero stat — total tutor count
        // ═══════════════════════════════════════════════════════════════
        private void LoadTotalCount()
        {
            const string sql = "SELECT COUNT(*) FROM Tutors";
            using (var con = new SqlConnection(_conn))
            using (var cmd = new SqlCommand(sql, con))
            {
                con.Open();
                lblTotalTutors.Text = cmd.ExecuteScalar().ToString();
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // Button Events
        // ═══════════════════════════════════════════════════════════════
        protected void btnFilter_Click(object sender, EventArgs e)
        {
            CurrentPage = 1;
            LoadTutors();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlSubject.SelectedIndex = 0;
            ddlRating.SelectedIndex = 0;
            ddlExperience.SelectedIndex = 0;
            ddlSort.SelectedIndex = 0;
            hdnMaxPrice.Value = "5000";
            CurrentPage = 1;
            LoadTotalCount();
            LoadTutors();
        }

        protected void ddlSort_Changed(object sender, EventArgs e)
        {
            CurrentPage = 1;
            LoadTutors();
        }

        protected void btnLoadMore_Click(object sender, EventArgs e)
        {
            CurrentPage++;
            LoadTutors();
        }

        protected void lbtnPage_Command(object sender, CommandEventArgs e)
        {
            int pg;
            if (int.TryParse(e.CommandArgument.ToString(), out pg) && pg > 0)
            {
                CurrentPage = pg;
                LoadTutors();
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // Core Loader
        // ═══════════════════════════════════════════════════════════════
        private void LoadTutors()
        {
            string search = txtSearch.Text.Trim();
            string subject = ddlSubject.SelectedValue;
            string sortBy = ddlSort.SelectedValue;

            double minRating = 0;
            double.TryParse(ddlRating.SelectedValue, out minRating);

            int minExp = 0;
            int.TryParse(ddlExperience.SelectedValue, out minExp);

            // 5000 = sentinel (no price filter)
            int maxPrice = 5000;
            int parsed;
            if (int.TryParse(hdnMaxPrice.Value, out parsed) && parsed > 0)
                maxPrice = parsed;

            // Subject tag badge
            pnlSubjectTag.Visible = !string.IsNullOrEmpty(subject);
            if (pnlSubjectTag.Visible)
                lblSubjectTag.Text = subject;

            // ORDER BY — safe switch, never touches user input
            string orderBy;
            switch (sortBy)
            {
                case "price_asc": orderBy = "PricePerHour ASC"; break;
                case "price_desc": orderBy = "PricePerHour DESC"; break;
                case "exp": orderBy = "ExperienceYears DESC"; break;
                default: orderBy = "ISNULL(Rating, 0) DESC"; break;
            }

            const string where = @"
                WHERE
                    (
                        @Search = ''
                        OR FullName LIKE '%' + @Search + '%'
                        OR Subject1 LIKE '%' + @Search + '%'
                        OR Subject2 LIKE '%' + @Search + '%'
                        OR AboutMe  LIKE '%' + @Search + '%'
                    )
                    AND (@Subject   = ''   OR Subject1 = @Subject OR Subject2 = @Subject)
                    AND (@MinRating = 0    OR ISNULL(Rating, 0)          >= @MinRating)
                    AND (@MinExp    = 0    OR ISNULL(ExperienceYears, 0) >= @MinExp)
                    AND (@MaxPrice  = 5000 OR ISNULL(PricePerHour, 0)   <= @MaxPrice)";

            string countSql = "SELECT COUNT(*) FROM Tutors " + where;

            string dataSql = string.Format(@"
                SELECT
                    TutorId,
                    ISNULL(FullName,        '')        AS FullName,
                    ISNULL(Qualification,   '')        AS Qualification,
                    ISNULL(ExperienceYears,  0)        AS ExperienceYears,
                    ISNULL(AboutMe,         '')        AS AboutMe,
                    ISNULL(PricePerHour,     0)        AS PricePerHour,
                    ISNULL(Subject1,  'General')       AS Subject1,
                    ISNULL(Subject2,        '')        AS Subject2,
                    ISNULL(Rating,         0.0)        AS Rating,
                    ISNULL(Facebook,        '')        AS Facebook,
                    ISNULL(Instagram,       '')        AS Instagram,
                    ISNULL(Twitter,         '')        AS Twitter,
                    ISNULL(YouTube,         '')        AS YouTube,
                    ProfileImage
                FROM Tutors
                {0}
                ORDER BY {1}
                OFFSET @Offset ROWS FETCH NEXT @PageSize ROWS ONLY",
                where, orderBy);

            try
            {
                using (var con = new SqlConnection(_conn))
                {
                    con.Open();

                    // ── Total count ────────────────────────────────────
                    int totalCount = 0;
                    using (var cmd = new SqlCommand(countSql, con))
                    {
                        AddParams(cmd, search, subject, minRating, minExp, maxPrice);
                        totalCount = Convert.ToInt32(cmd.ExecuteScalar());
                    }

                    int totalPages = (int)Math.Ceiling((double)totalCount / PageSize);
                    if (totalPages < 1) totalPages = 1;
                    if (CurrentPage > totalPages) CurrentPage = totalPages;

                    lblCount.Text = totalCount.ToString();
                    lblTotalCount.Text = totalCount.ToString();
                    lblCurrentPage.Text = CurrentPage.ToString();
                    lblTotalPages.Text = totalPages.ToString();
                    lblPageCount.Text = Math.Min(CurrentPage * PageSize, totalCount).ToString();
                    pnlLoadMore.Visible = CurrentPage < totalPages;

                    // ── Paged data ─────────────────────────────────────
                    using (var cmd = new SqlCommand(dataSql, con))
                    {
                        AddParams(cmd, search, subject, minRating, minExp, maxPrice);
                        cmd.Parameters.AddWithValue("@Offset", (CurrentPage - 1) * PageSize);
                        cmd.Parameters.AddWithValue("@PageSize", PageSize);

                        var dt = new DataTable();
                        using (var da = new SqlDataAdapter(cmd))
                            da.Fill(dt);

                        // ── varbinary ProfileImage → base64 data URI ───
                        dt.Columns.Add("ProfileImageSrc", typeof(string));
                        string fallback = ResolveUrl("~/Assets/default-tutor.png");

                        foreach (DataRow row in dt.Rows)
                        {
                            try
                            {
                                if (row["ProfileImage"] != DBNull.Value)
                                {
                                    byte[] bytes = (byte[])row["ProfileImage"];
                                    row["ProfileImageSrc"] = bytes.Length > 0
                                        ? "data:image/jpeg;base64," +
                                          Convert.ToBase64String(bytes)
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

                        bool hasRows = dt.Rows.Count > 0;
                        pnlEmpty.Visible = !hasRows;
                        pnlLoadMore.Visible = hasRows && CurrentPage < totalPages;
                        rptTutors.DataSource = hasRows ? (object)dt : null;
                        rptTutors.DataBind();
                    }

                    BuildPagination(CurrentPage, totalPages);
                }
            }
            catch (Exception ex)
            {
                lblCount.Text = "Error: " + ex.Message;
                pnlEmpty.Visible = true;
                pnlLoadMore.Visible = false;
                rptTutors.DataSource = null;
                rptTutors.DataBind();
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // Shared SQL Parameter Helper
        // ═══════════════════════════════════════════════════════════════
        private void AddParams(SqlCommand cmd, string search, string subject,
                               double minRating, int minExp, int maxPrice)
        {
            cmd.Parameters.AddWithValue("@Search", search);
            cmd.Parameters.AddWithValue("@Subject", subject);
            cmd.Parameters.AddWithValue("@MinRating", minRating);
            cmd.Parameters.AddWithValue("@MinExp", minExp);
            cmd.Parameters.AddWithValue("@MaxPrice", maxPrice);
        }

        // ═══════════════════════════════════════════════════════════════
        // Pagination Builder
        // ═══════════════════════════════════════════════════════════════
        private void BuildPagination(int current, int total)
        {
            if (total <= 1)
            {
                rptPages.DataSource = null;
                rptPages.DataBind();
                return;
            }

            var pages = new DataTable();
            pages.Columns.Add("Label", typeof(string));
            pages.Columns.Add("Page", typeof(int));
            pages.Columns.Add("IsActive", typeof(bool));
            pages.Columns.Add("IsDots", typeof(bool));

            bool lastWasDots = false;
            for (int i = 1; i <= total; i++)
            {
                bool show = i == 1 || i == total ||
                            i == current || i == current - 1 ||
                            i == current + 1;
                if (show)
                {
                    pages.Rows.Add(i.ToString(), i, i == current, false);
                    lastWasDots = false;
                }
                else if (!lastWasDots)
                {
                    pages.Rows.Add("...", 0, false, true);
                    lastWasDots = true;
                }
            }

            rptPages.DataSource = pages;
            rptPages.DataBind();
        }

        // ═══════════════════════════════════════════════════════════════
        // Initials fallback for avatar (called from ASPX)
        // ═══════════════════════════════════════════════════════════════
        protected string GetInitials(object fullName)
        {
            if (fullName == null || string.IsNullOrWhiteSpace(fullName.ToString()))
                return "T";
            string[] parts = fullName.ToString().Trim().Split(' ');
            return parts.Length >= 2
                ? (parts[0][0].ToString() + parts[1][0].ToString()).ToUpper()
                : fullName.ToString()[0].ToString().ToUpper();
        }

        // ═══════════════════════════════════════════════════════════════
        // Social Badges (called from ASPX via <%# BuildSocialBadges(...) %>)
        // ═══════════════════════════════════════════════════════════════
        protected string BuildSocialBadges(object fb, object ig,
                                           object tw, object yt, object vid)
        {
            var sb = new StringBuilder();

            string facebook = fb != null ? fb.ToString().Trim() : "";
            string instagram = ig != null ? ig.ToString().Trim() : "";
            string twitter = tw != null ? tw.ToString().Trim() : "";
            string youtube = yt != null ? yt.ToString().Trim() : "";

            if (!string.IsNullOrEmpty(facebook))
                sb.Append(Badge("fa-brands fa-facebook", "Facebook", "#1877f2", "#e7f0fd", facebook));
            if (!string.IsNullOrEmpty(instagram))
                sb.Append(Badge("fa-brands fa-instagram", "Instagram", "#e1306c", "#fce4ec", instagram));
            if (!string.IsNullOrEmpty(twitter))
                sb.Append(Badge("fa-brands fa-x-twitter", "Twitter", "#1da1f2", "#e3f2fd", twitter));
            if (!string.IsNullOrEmpty(youtube))
                sb.Append(Badge("fa-brands fa-youtube", "YouTube", "#ff0000", "#fce8e8", youtube));

            return sb.ToString();
        }

        private string Badge(string icon, string label,
                             string color, string bg, string url)
        {
            return string.Format(
                "<a href='{0}' target='_blank' title='{1}' " +
                "style='display:inline-flex;align-items:center;gap:4px;" +
                "padding:3px 9px;border-radius:6px;background:{2};" +
                "font-size:0.7rem;font-weight:600;color:{3};" +
                "text-decoration:none;font-family:Plus Jakarta Sans,sans-serif;'>" +
                "<i class='{4}' style='font-size:0.66rem;'></i>{1}</a>",
                url, label, bg, color, icon);
        }
    }
}