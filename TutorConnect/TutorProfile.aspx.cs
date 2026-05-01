using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;

namespace TutorConnect
{
    public partial class TutorProfile : Page
    {
        private readonly string conStr =
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["TutorID"] == null)
            {
                Response.Redirect("TutorLogin.aspx");
                return;
            }

            if (!IsPostBack)
                LoadProfile();
        }

        private void LoadProfile()
        {
            int tutorId = Convert.ToInt32(Session["TutorID"]);

            // Main profile
            using (SqlConnection con = new SqlConnection(conStr))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT * FROM Tutors WHERE TutorId = @id", con))
            {
                cmd.Parameters.AddWithValue("@id", tutorId);
                con.Open();

                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (!dr.Read()) return;

                    string name = dr["FullName"].ToString();
                    string qual = dr["Qualification"].ToString();

                    // Nav + header labels
                    lblNavName.Text = name;
                    lblName.Text = name;
                    lblQualification.Text = qual;
                    lblAvatarInitial.Text = name.Length > 0
                        ? name.Substring(0, 1).ToUpper() : "T";

                    // Form fields
                    txtName.Text = name;
                    txtQualification.Text = qual;
                    txtExperience.Text = dr["ExperienceYears"].ToString();
                    txtPrice.Text = dr["PricePerHour"].ToString();
                    txtAbout.Text = dr["AboutMe"].ToString();
                    txtSubject1.Text = dr["Subject1"].ToString();
                    txtSubject2.Text = dr["Subject2"].ToString();

                    // Social links — form + display
                    string fb = dr["Facebook"].ToString();
                    string tw = dr["Twitter"].ToString();
                    string ig = dr["Instagram"].ToString();
                    string yt = dr["YouTube"].ToString();

                    txtFacebook.Text = fb;
                    txtTwitter.Text = tw;
                    txtInstagram.Text = ig;
                    txtYouTube.Text = yt;

                    lnkFacebook.NavigateUrl = !string.IsNullOrWhiteSpace(fb) ? fb : "#";
                    lnkTwitter.NavigateUrl = !string.IsNullOrWhiteSpace(tw) ? tw : "#";
                    lnkInstagram.NavigateUrl = !string.IsNullOrWhiteSpace(ig) ? ig : "#";
                    lnkYouTube.NavigateUrl = !string.IsNullOrWhiteSpace(yt) ? yt : "#";

                    // Rating
                    double rating = dr["Rating"] != DBNull.Value
                        ? Convert.ToDouble(dr["Rating"]) : 0;
                    lblRating.Text = rating.ToString("0.0");
                    lblRatingStat.Text = rating.ToString("0.0");
                    litStars.Text = BuildStars(rating);

                    // Profile image
                    if (dr["ProfileImage"] != DBNull.Value)
                    {
                        byte[] img = (byte[])dr["ProfileImage"];
                        if (img.Length > 0)
                            imgProfile.ImageUrl = "data:image/jpeg;base64,"
                                + Convert.ToBase64String(img);
                    }

                    // Intro video
                    if (dr["Video"] != DBNull.Value)
                    {
                        byte[] vid = (byte[])dr["Video"];
                        if (vid.Length > 0)
                            videoPreview.Attributes["src"] = "data:video/mp4;base64,"
                                + Convert.ToBase64String(vid);
                    }
                }
            }

            // Quick stats
            LoadStats(tutorId);
        }

        private void LoadStats(int tutorId)
        {
            const string sql = @"
                SELECT
                    (SELECT COUNT(*) FROM Bookings
                     WHERE TutorId = @id AND Status = 'Completed')  AS Sessions,
                    (SELECT COUNT(DISTINCT StudentId) FROM Bookings
                     WHERE TutorId = @id)                            AS Students,
                    (SELECT COUNT(*) FROM Reviews
                     WHERE TutorId = @id)                            AS Reviews";

            using (SqlConnection con = new SqlConnection(conStr))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@id", tutorId);
                con.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        lblTotalSessions.Text = dr["Sessions"].ToString();
                        lblTotalStudents.Text = dr["Students"].ToString();
                        lblReviewCount.Text = dr["Reviews"].ToString();
                    }
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            byte[] img = fuImage.HasFile ? fuImage.FileBytes : null;
            byte[] vid = fuVideo.HasFile ? fuVideo.FileBytes : null;

            // Sync social links from text boxes to display links
            lnkFacebook.NavigateUrl = txtFacebook.Text;
            lnkTwitter.NavigateUrl = txtTwitter.Text;
            lnkInstagram.NavigateUrl = txtInstagram.Text;
            lnkYouTube.NavigateUrl = txtYouTube.Text;

            using (SqlConnection con = new SqlConnection(conStr))
            using (SqlCommand cmd = new SqlCommand(@"
                UPDATE Tutors SET
                    FullName        = @n,
                    Qualification   = @q,
                    ExperienceYears = @e,
                    PricePerHour    = @p,
                    AboutMe         = @a,
                    Subject1        = @s1,
                    Subject2        = @s2,
                    Facebook        = @fb,
                    Twitter         = @tw,
                    Instagram       = @ig,
                    YouTube         = @yt,
                    ProfileImage    = ISNULL(@img, ProfileImage),
                    Video           = ISNULL(@vid, Video),
                    UpdatedAt       = GETDATE()
                WHERE TutorId = @id", con))
            {
                cmd.Parameters.Add("@id", SqlDbType.Int).Value =
                    Convert.ToInt32(Session["TutorID"]);
                cmd.Parameters.Add("@n", SqlDbType.NVarChar).Value = txtName.Text.Trim();
                cmd.Parameters.Add("@q", SqlDbType.NVarChar).Value = txtQualification.Text.Trim();
                cmd.Parameters.Add("@e", SqlDbType.Int).Value =
                    int.TryParse(txtExperience.Text, out int exp) ? exp : 0;
                cmd.Parameters.Add("@p", SqlDbType.Decimal).Value =
                    decimal.TryParse(txtPrice.Text, out decimal price) ? price : 0;
                cmd.Parameters.Add("@a", SqlDbType.NVarChar).Value = txtAbout.Text.Trim();
                cmd.Parameters.Add("@s1", SqlDbType.NVarChar).Value = txtSubject1.Text.Trim();
                cmd.Parameters.Add("@s2", SqlDbType.NVarChar).Value = txtSubject2.Text.Trim();
                cmd.Parameters.Add("@fb", SqlDbType.NVarChar).Value = txtFacebook.Text.Trim();
                cmd.Parameters.Add("@tw", SqlDbType.NVarChar).Value = txtTwitter.Text.Trim();
                cmd.Parameters.Add("@ig", SqlDbType.NVarChar).Value = txtInstagram.Text.Trim();
                cmd.Parameters.Add("@yt", SqlDbType.NVarChar).Value = txtYouTube.Text.Trim();

                cmd.Parameters.Add(new SqlParameter("@img", SqlDbType.VarBinary, -1)
                { Value = (object)img ?? DBNull.Value });
                cmd.Parameters.Add(new SqlParameter("@vid", SqlDbType.VarBinary, -1)
                { Value = (object)vid ?? DBNull.Value });

                con.Open();
                cmd.ExecuteNonQuery();
            }

            // Update session name
            Session["TutorName"] = txtName.Text.Trim();

            Response.Redirect("TutorProfile.aspx?saved=1");
        }

        private string BuildStars(double rating)
        {
            var sb = new StringBuilder();
            int full = (int)Math.Floor(rating);
            bool half = (rating - full) >= 0.5;

            for (int i = 1; i <= 5; i++)
            {
                if (i <= full)
                    sb.Append("<i class='fas fa-star' style='color:#F59E0B;font-size:.9rem'></i>");
                else if (i == full + 1 && half)
                    sb.Append("<i class='fas fa-star-half-stroke' style='color:#F59E0B;font-size:.9rem'></i>");
                else
                    sb.Append("<i class='far fa-star' style='color:#D1DCE8;font-size:.9rem'></i>");
            }
            return sb.ToString();
        }
    }
}