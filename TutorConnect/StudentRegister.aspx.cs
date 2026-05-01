using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;

namespace TutorConnect
{
    public partial class StudentRegister : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        protected void btnHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "";
            lblMessage.CssClass = "text-red-500 text-center block";

            // ── 1. Full Name: letters and spaces only ──────────────────────────
            string fullName = txtFullName.Text.Trim();
            if (string.IsNullOrWhiteSpace(fullName) || !Regex.IsMatch(fullName, @"^[A-Za-z\s]+$"))
            {
                lblMessage.Text = "❌ Full name must contain letters only (no numbers or special characters).";
                return;
            }

            // ── 2. Email: valid @gmail.com address ────────────────────────────
            string email = txtEmail.Text.Trim();
            if (!Regex.IsMatch(email, @"^[a-zA-Z0-9._%+\-]+@gmail\.com$"))
            {
                lblMessage.Text = "❌ Email must be a valid @gmail.com address.";
                return;
            }

            // ── 3. Phone: digits only, 7–15 characters ────────────────────────
            string phone = txtPhone.Text.Trim();
            if (!Regex.IsMatch(phone, @"^\d{7,15}$"))
            {
                lblMessage.Text = "❌ Phone number must contain digits only (7–15 digits).";
                return;
            }

            // ── 4. Education level selected ───────────────────────────────────
            if (string.IsNullOrEmpty(ddlEducation.SelectedValue))
            {
                lblMessage.Text = "❌ Please select your education level.";
                return;
            }

            // ── 5. Password minimum length ────────────────────────────────────
            if (txtPassword.Text.Length < 6)
            {
                lblMessage.Text = "❌ Password must be at least 6 characters.";
                return;
            }

            // ── 6. Passwords match ────────────────────────────────────────────
            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                lblMessage.Text = "❌ Passwords do not match.";
                return;
            }

            // ── 7. Database: duplicate email check + insert ───────────────────
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                SqlCommand check = new SqlCommand(
                    "SELECT COUNT(*) FROM Students WHERE Email = @Email", con);
                check.Parameters.AddWithValue("@Email", email);
                int exists = (int)check.ExecuteScalar();

                if (exists > 0)
                {
                    lblMessage.Text = "❌ This email is already registered.";
                    return;
                }

                SqlCommand cmd = new SqlCommand(
                    @"INSERT INTO Students (FullName, Email, Phone, EducationLevel, Password, CreatedAt, UpdatedAt)
                      VALUES (@FullName, @Email, @Phone, @Education, @Password, GETDATE(), GETDATE())", con);

                cmd.Parameters.AddWithValue("@FullName", fullName);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Phone", phone);
                cmd.Parameters.AddWithValue("@Education", ddlEducation.SelectedValue);
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text); // hash in production!

                cmd.ExecuteNonQuery();
            }

            lblMessage.CssClass = "text-green-600 text-center block";
            lblMessage.Text = "✅ Registration Successful! You can now login.";
        }
    }
}