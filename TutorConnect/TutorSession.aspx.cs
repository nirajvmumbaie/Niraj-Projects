using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace TutorApp
{
    public partial class TutorSession : Page
    {
        private string CS => ConfigurationManager.ConnectionStrings["DB"].ConnectionString;
        private int TutorId => Convert.ToInt32(Session["TutorId"] ?? 0);

        // ══════════════════════════════════════════════════════════════════
        //  PAGE LOAD
        // ══════════════════════════════════════════════════════════════════
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["TutorId"] == null)
            {
                Response.Redirect("TutorLogin.aspx", true);
                return;
            }

            if (!IsPostBack)
            {
                GenSID();
                LoadStudents();
                LoadStats();
                txtDate.Text = DateTime.Today.ToString("yyyy-MM-dd");
                lblW.Text = Session["TutorName"] != null
                               ? Session["TutorName"].ToString()
                               : "Tutor Dashboard";
            }
        }

        // ══════════════════════════════════════════════════════════════════
        //  GENERATE SESSION ID
        // ══════════════════════════════════════════════════════════════════
        private void GenSID()
        {
            string sid = "SES-" + DateTime.Now.ToString("yyyyMMdd") + "-" + new Random().Next(1000, 9999);
            lblSID.Text = sid;
            hdnSID.Value = sid;
        }

        // ══════════════════════════════════════════════════════════════════
        //  LOAD STUDENT DROPDOWN
        // ══════════════════════════════════════════════════════════════════
        private void LoadStudents()
        {
            string sql = @"
                SELECT b.BookingId,
                       b.Subject,
                       b.SessionDate,
                       s.FullName AS SName
                FROM   [DB].[dbo].[Bookings] b
                JOIN   [DB].[dbo].[Students] s ON s.StudentId = b.StudentId
                WHERE  b.TutorId    = @TId
                  AND  b.Status     = 'Confirmed'
                  AND  b.SessionDate >= CAST(GETDATE() AS DATE)
                ORDER  BY b.SessionDate ASC";

            using (var cn = new SqlConnection(CS))
            using (var cm = new SqlCommand(sql, cn))
            {
                cm.Parameters.AddWithValue("@TId", TutorId);
                cn.Open();
                using (var dr = cm.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        var li = new ListItem(
                            dr["SName"] + " — " + dr["Subject"] +
                            " (" + Convert.ToDateTime(dr["SessionDate"]).ToString("MMM dd") + ")",
                            dr["BookingId"].ToString());

                        li.Attributes["data-nm"] = dr["SName"].ToString();
                        li.Attributes["data-sub"] = dr["Subject"].ToString();
                        ddlStu.Items.Add(li);
                    }
                }
            }
        }

        // ══════════════════════════════════════════════════════════════════
        //  LOAD TUTOR STATS
        // ══════════════════════════════════════════════════════════════════
        private void LoadStats()
        {
            string sql = @"
                SELECT COUNT(*) AS Total,
                       SUM(CASE WHEN s.Status = 'Completed' THEN 1 ELSE 0 END) AS Done
                FROM   [DB].[dbo].[Sessions] s
                JOIN   [DB].[dbo].[Bookings] b ON b.BookingId = s.BookingId
                WHERE  b.TutorId = @TId";

            using (var cn = new SqlConnection(CS))
            using (var cm = new SqlCommand(sql, cn))
            {
                cm.Parameters.AddWithValue("@TId", TutorId);
                cn.Open();
                using (var dr = cm.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        lblST.Text = dr["Total"].ToString();
                        lblSD.Text = dr["Done"].ToString();
                    }
                }
            }
        }

        // ══════════════════════════════════════════════════════════════════
        //  CREATE SESSION
        // ══════════════════════════════════════════════════════════════════
        protected void btnCr_Click(object sender, EventArgs e)
        {
            pnlErr.Visible = false;

            string errMsg;
            if (!Validate(out errMsg))
            {
                lblErr.Text = errMsg;
                pnlErr.Visible = true;
                return;
            }

            try
            {
                int bid = Convert.ToInt32(ddlStu.SelectedValue);
                string sAP = hdnSAMPM.Value;
                string eAP = hdnEAMPM.Value;
                var start = DateTime.Parse(txtST.Text + " " + sAP).TimeOfDay;
                var end = DateTime.Parse(txtET.Text + " " + eAP).TimeOfDay;
                string link = txtLink.Text.Trim();
                string plat = ddlPlat.SelectedValue;

                if (string.IsNullOrEmpty(link))
                    link = MakeLink(plat, hdnSID.Value);

                string sql = @"
                    INSERT INTO [DB].[dbo].[Sessions]
                        (BookingId, MeetingLink, MeetingPlatform,
                         TutorStarted, StudentJoined,
                         SessionStartTime, SessionEndTime,
                         Status, CreatedAt, Password)
                    VALUES
                        (@Bid, @Lnk, @Plat,
                         0, 0,
                         @ST, @ET,
                         'Scheduled', GETDATE(), @Pwd);
                    SELECT SCOPE_IDENTITY();";

                int newId;
                using (var cn = new SqlConnection(CS))
                using (var cm = new SqlCommand(sql, cn))
                {
                    cm.Parameters.AddWithValue("@Bid", bid);
                    cm.Parameters.AddWithValue("@Lnk", link);
                    cm.Parameters.AddWithValue("@Plat", plat);
                    cm.Parameters.AddWithValue("@ST", start);
                    cm.Parameters.AddWithValue("@ET", end);
                    cm.Parameters.AddWithValue("@Pwd", txtPwd.Text.Trim());
                    cn.Open();
                    newId = Convert.ToInt32(cm.ExecuteScalar());
                }

                string sessionIdDisplay = "SES-" + newId.ToString("D6");
                string timeDisplay = txtDate.Text + " · " +
                                          txtST.Text + " " + sAP + " – " +
                                          txtET.Text + " " + eAP;

                lblOKId.Text = sessionIdDisplay;
                lblOKPwd.Text = txtPwd.Text.Trim();
                lblOKLink.Text = link;
                lblOKTime.Text = timeDisplay;

                // Set student page link using HyperLink control
                hlStudentPage.NavigateUrl = "StudentSession.aspx?sid=" + newId.ToString();

                pnlF.Visible = false;
                pnlOK.Visible = true;

                LoadStats();
            }
            catch (Exception ex)
            {
                lblErr.Text = "Error creating session: " + ex.Message;
                pnlErr.Visible = true;
            }
        }

        // ══════════════════════════════════════════════════════════════════
        //  SERVER VALIDATION
        // ══════════════════════════════════════════════════════════════════
        private bool Validate(out string msg)
        {
            msg = string.Empty;

            if (string.IsNullOrWhiteSpace(ddlPlat.SelectedValue))
            { msg = "Please select a meeting platform."; return false; }

            if (string.IsNullOrWhiteSpace(txtLink.Text) || !txtLink.Text.Trim().StartsWith("http"))
            { msg = "Enter a valid meeting URL starting with http."; return false; }

            if (string.IsNullOrWhiteSpace(txtPwd.Text) || txtPwd.Text.Length < 6)
            { msg = "Password must be at least 6 characters."; return false; }

            DateTime dt;
            if (!DateTime.TryParse(txtDate.Text, out dt) || dt.Date < DateTime.Today)
            { msg = "Please select a valid future date."; return false; }

            TimeSpan st;
            if (!TimeSpan.TryParse(txtST.Text, out st))
            { msg = "Please enter a valid start time."; return false; }

            TimeSpan et;
            if (!TimeSpan.TryParse(txtET.Text, out et) || et <= st)
            { msg = "End time must be after start time."; return false; }

            if (string.IsNullOrWhiteSpace(ddlStu.SelectedValue))
            { msg = "Please select a student booking."; return false; }

            return true;
        }

        // ══════════════════════════════════════════════════════════════════
        //  NEW SESSION RESET
        // ══════════════════════════════════════════════════════════════════
        protected void btnNew_Click(object sender, EventArgs e)
        {
            pnlOK.Visible = false;
            pnlF.Visible = true;
            pnlErr.Visible = false;
            txtPwd.Text = string.Empty;
            txtLink.Text = string.Empty;
            txtST.Text = string.Empty;
            txtET.Text = string.Empty;
            txtDate.Text = DateTime.Today.ToString("yyyy-MM-dd");
            ddlStu.SelectedIndex = 0;
            ddlPlat.SelectedIndex = 0;
            hdnSAMPM.Value = "AM";
            hdnEAMPM.Value = "AM";
            hlStudentPage.NavigateUrl = "StudentSession.aspx";
            GenSID();
        }

        // ══════════════════════════════════════════════════════════════════
        //  HELPERS
        // ══════════════════════════════════════════════════════════════════
        private string MakeLink(string plat, string sid)
        {
            if (plat == "Zoom") return "https://zoom.us/j/" + new Random().Next(10000000, 99999999);
            if (plat == "Meet") return "https://meet.google.com/tutor-" + sid.ToLower();
            if (plat == "Teams") return "https://teams.microsoft.com/l/meetup-join/" + sid;
            return "https://tutorhub.app/room/" + sid;
        }
    }
}