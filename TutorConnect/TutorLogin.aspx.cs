using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace TutorConnect
{
    public partial class TutorLogin : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                Session.Clear();
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            // Basic validation
            if (string.IsNullOrWhiteSpace(email) ||
                string.IsNullOrWhiteSpace(password))
            {
                ShowError("Email and password are required.");
                return;
            }

            string cs = ConfigurationManager
                .ConnectionStrings["DB"].ConnectionString;

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                using (SqlCommand cmd = new SqlCommand(
                    @"SELECT TutorId, FullName
                      FROM   Tutors
                      WHERE  Email    = @Email
                        AND  Password = @Password", con))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Password", password);
                    con.Open();

                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            Session["TutorID"] = dr["TutorId"].ToString();
                            Session["TutorName"] = dr["FullName"].ToString();

                            // SweetAlert success then redirect
                            string script = @"
                                Swal.fire({
                                    icon: 'success',
                                    title: 'Login Successful',
                                    text:  'Welcome back!',
                                    timer: 1400,
                                    showConfirmButton: false,
                                    background: '#fff',
                                    iconColor: '#1B3C53'
                                }).then(function() {
                                    window.location = 'TutorDashboard.aspx';
                                });";
                            ClientScript.RegisterStartupScript(
                                GetType(), "loginOk", script, true);
                        }
                        else
                        {
                            ShowError("Invalid email or password. Please try again.");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("[TutorLogin] " + ex.Message);
                ShowError("Something went wrong. Please try again later.");
            }
        }

        private void ShowError(string message)
        {
            pnlError.Visible = true;
            lblError.Text = message;
        }
    }
}