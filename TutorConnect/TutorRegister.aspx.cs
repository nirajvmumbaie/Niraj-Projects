using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;

namespace TutorConnect
{
    public partial class TutorRegister : Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            // ── 1. Full Name: letters and spaces only ──────────────────────────
            if (string.IsNullOrWhiteSpace(fullName) || !Regex.IsMatch(fullName, @"^[A-Za-z\s]+$"))
            {
                ShowError("Full name must contain letters only — no numbers or special characters.");
                return;
            }

            // ── 2. Email: valid @gmail.com address ────────────────────────────
            if (!Regex.IsMatch(email, @"^[a-zA-Z0-9._%+\-]+@gmail\.com$"))
            {
                ShowError("Email must be a valid @gmail.com address.");
                return;
            }

            // ── 3. Password: min 8 chars, must contain letter + number ─────────
            if (password.Length < 8 ||
                !Regex.IsMatch(password, @"[A-Za-z]") ||
                !Regex.IsMatch(password, @"[0-9]"))
            {
                ShowError("Password must be at least 8 characters and contain both letters and numbers.");
                return;
            }

            string connStr = ConfigurationManager
                .ConnectionStrings["DB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(@"
                INSERT INTO Tutors
                    (FullName, Email, Password,
                     Qualification, ExperienceYears, AboutMe,
                     PricePerHour, ProfileImage,
                     CreatedAt, UpdatedAt)
                VALUES
                    (@FullName, @Email, @Password,
                     NULL, NULL, NULL,
                     NULL, NULL,
                     GETDATE(), GETDATE())", con))
            {
                cmd.Parameters.AddWithValue("@FullName", fullName);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", password); // hash in production!

                try
                {
                    con.Open();
                    cmd.ExecuteNonQuery();

                    pnlError.Visible = false;

                    string script = @"
                        Swal.fire({
                            icon: 'success',
                            title: 'Account Created!',
                            text:  'Your tutor account is ready. Please sign in.',
                            timer: 2000,
                            showConfirmButton: false,
                            background: '#fff',
                            iconColor: '#1B3C53'
                        }).then(function() {
                            window.location = 'TutorLogin.aspx';
                        });";

                    ClientScript.RegisterStartupScript(
                        GetType(), "regOk", script, true);

                    ClearForm();
                }
                catch (SqlException ex)
                {
                    if (ex.Message.Contains("UNIQUE") ||
                        ex.Number == 2627 || ex.Number == 2601)
                        ShowError("This email is already registered. Please sign in.");
                    else
                        ShowError("Registration failed. Please try again.");
                }
            }
        }

        private void ClearForm()
        {
            txtFullName.Text = string.Empty;
            txtEmail.Text = string.Empty;
            txtPassword.Text = string.Empty;
        }

        private void ShowError(string message)
        {
            pnlError.Visible = true;
            lblError.Text = message;
        }
    }
}