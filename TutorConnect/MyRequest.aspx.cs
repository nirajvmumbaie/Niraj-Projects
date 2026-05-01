using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TutorConnect
{
    public partial class MyRequest : Page
    {
        private static string CS =>
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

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
                Response.Redirect("StudentLogin.aspx?ReturnUrl=MyRequest.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadStats();
                LoadRequests("newest");
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // 1. Stats
        // ═══════════════════════════════════════════════════════════════
        private void LoadStats()
        {
            const string sql = @"
                SELECT
                    COUNT(*)                                              AS Total,
                    SUM(CASE WHEN Status = 'Pending'   THEN 1 ELSE 0 END) AS Pending,
                    SUM(CASE WHEN Status = 'Confirmed' THEN 1 ELSE 0 END) AS Confirmed,
                    SUM(CASE WHEN Status = 'Completed' THEN 1 ELSE 0 END) AS Completed
                FROM Bookings
                WHERE StudentId = @StudentId";

            using (var con = new SqlConnection(CS))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@StudentId", StudentId);
                con.Open();
                using (var dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        lblTotal.Text = dr["Total"].ToString();
                        lblPending.Text = dr["Pending"].ToString();
                        lblConfirmed.Text = dr["Confirmed"].ToString();
                        lblCompleted.Text = dr["Completed"].ToString();
                    }
                }
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // 2. Load Requests
        // ═══════════════════════════════════════════════════════════════
        private void LoadRequests(string sort)
        {
            string orderBy;
            switch (sort)
            {
                case "oldest": orderBy = "b.CreatedAt ASC"; break;
                case "session": orderBy = "b.SessionDate ASC"; break;
                case "price_hi": orderBy = "b.TotalAmount DESC"; break;
                case "price_lo": orderBy = "b.TotalAmount ASC"; break;
                default: orderBy = "b.CreatedAt DESC"; break;
            }

            string sql = string.Format(@"
                SELECT  b.BookingId,
                        b.TutorId,
                        b.Subject,
                        b.SessionDate,
                        b.SessionStartTime,
                        b.SessionDurationMinutes,
                        b.PricePerHour,
                        b.TotalAmount,
                        b.Status,
                        b.Message,
                        b.CreatedAt,
                        t.FullName    AS TutorName,
                        t.ProfileImage
                FROM    Bookings b
                JOIN    Tutors   t ON t.TutorId = b.TutorId
                WHERE   b.StudentId = @StudentId
                ORDER   BY {0}", orderBy);

            var dt = new DataTable();
            using (var con = new SqlConnection(CS))
            using (var da = new SqlDataAdapter(sql, con))
            {
                da.SelectCommand.Parameters.AddWithValue("@StudentId", StudentId);
                da.Fill(dt);
            }

            // ── varbinary ProfileImage → base64 ────────────────────────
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

            bool hasRows = dt.Rows.Count > 0;
            pnlEmpty.Visible = !hasRows;
            rptRequests.DataSource = hasRows ? (object)dt : null;
            rptRequests.DataBind();
        }

        // ═══════════════════════════════════════════════════════════════
        // 3. ItemDataBound
        // ═══════════════════════════════════════════════════════════════
        protected void rptRequests_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item &&
                e.Item.ItemType != ListItemType.AlternatingItem) return;

            var row = (DataRowView)e.Item.DataItem;

            // ── Avatar ─────────────────────────────────────────────────
            var litAvatar = (Literal)e.Item.FindControl("litAvatar");
            string name = row["TutorName"].ToString();
            string imgSrc = row["ProfileImageSrc"].ToString();
            string fallback = ResolveUrl("~/Assets/default-tutor.png");

            if (imgSrc != fallback)
                litAvatar.Text = string.Format(
                    "<img src=\"{0}\" alt=\"{1}\" class=\"tav\" />",
                    imgSrc, Server.HtmlEncode(name));
            else
                litAvatar.Text = string.Format(
                    "<div class=\"tav-i\">{0}</div>",
                    GetInitials(name));

            // ── Status icon ────────────────────────────────────────────
            var litStatusIcon = (Literal)e.Item.FindControl("litStatusIcon");
            string status = row["Status"].ToString().ToLower();
            switch (status)
            {
                case "pending":
                    litStatusIcon.Text = "<i class='fa-solid fa-hourglass-half' style='margin-right:3px;'></i>";
                    break;
                case "confirmed":
                    litStatusIcon.Text = "<i class='fa-solid fa-circle-check' style='margin-right:3px;'></i>";
                    break;
                case "completed":
                    litStatusIcon.Text = "<i class='fa-solid fa-flag-checkered' style='margin-right:3px;'></i>";
                    break;
                case "cancelled":
                    litStatusIcon.Text = "<i class='fa-solid fa-ban' style='margin-right:3px;'></i>";
                    break;
                default:
                    litStatusIcon.Text = "";
                    break;
            }

            // ── Message panel ──────────────────────────────────────────
            var pnlMsg = (Panel)e.Item.FindControl("pnlMsg");
            var lblMsg = (Label)e.Item.FindControl("lblMsg");
            string msg = row["Message"] == DBNull.Value ? "" : row["Message"].ToString().Trim();
            if (!string.IsNullOrWhiteSpace(msg))
            {
                pnlMsg.Visible = true;
                lblMsg.Text = Server.HtmlEncode(msg);
            }

            // ── Cancel button — only for Pending ──────────────────────
            var litCancelBtn = (Literal)e.Item.FindControl("litCancelBtn");
            if (status == "pending")
            {
                string bookingId = row["BookingId"].ToString();
                litCancelBtn.Text = string.Format(
                    "<button type=\"button\" class=\"btn-cancel\" " +
                    "onclick=\"openCancelModal('{0}')\">" +
                    "<i class='fa-solid fa-ban'></i>Cancel</button>",
                    bookingId);
            }
            else
            {
                litCancelBtn.Text = "";
            }
        }

        // ═══════════════════════════════════════════════════════════════
        // 4. ItemCommand (not used — cancel handled via hidden button)
        // ═══════════════════════════════════════════════════════════════
        protected void rptRequests_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            // Reserved for future inline commands
        }

        // ═══════════════════════════════════════════════════════════════
        // 5. Sort Changed
        // ═══════════════════════════════════════════════════════════════
        protected void ddlSort_Changed(object sender, EventArgs e)
        {
            LoadRequests(ddlSort.SelectedValue);
        }

        // ═══════════════════════════════════════════════════════════════
        // 6. Cancel Trigger
        // ═══════════════════════════════════════════════════════════════
        protected void btnCancelTrigger_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(hfCancelId.Value, out int bookingId) || bookingId == 0)
                return;

            const string sql = @"
                UPDATE Bookings
                SET    Status    = 'Cancelled',
                       UpdatedAt = GETDATE()
                WHERE  BookingId  = @BookingId
                  AND  StudentId  = @StudentId
                  AND  Status     = 'Pending'";

            try
            {
                using (var con = new SqlConnection(CS))
                using (var cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@BookingId", bookingId);
                    cmd.Parameters.AddWithValue("@StudentId", StudentId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                hfCancelId.Value = "";
                Response.Redirect("MyRequest.aspx?cancelled=1");
            }
            catch
            {
                LoadStats();
                LoadRequests(ddlSort.SelectedValue);
            }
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