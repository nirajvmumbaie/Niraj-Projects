using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;

namespace TutorConnect
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        protected void btnSendOTP_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();

            Random rnd = new Random();
            string otp = rnd.Next(100000, 999999).ToString();
            DateTime expiry = DateTime.Now.AddMinutes(5);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                string query = "UPDATE Tutors SET OTP=@otp, OTPExpiry=@exp WHERE Email=@Email";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@otp", otp);
                cmd.Parameters.AddWithValue("@exp", expiry);
                cmd.Parameters.AddWithValue("@Email", email);

                int result = cmd.ExecuteNonQuery();

                if (result > 0)
                {
                    SendOTP(email, otp);
                    lblMsg.Text = "OTP sent to your email.";
                }
                else
                {
                    lblMsg.Text = "Email not found.";
                }
            }
        }

        protected void btnVerify_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string otp = txtOTP.Text.Trim();
            string newPassword = txtPassword.Text.Trim();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                string query = @"UPDATE Tutors 
                                 SET Password=@pass, OTP=NULL, OTPExpiry=NULL 
                                 WHERE Email=@Email AND OTP=@otp AND OTPExpiry > GETDATE()";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@pass", newPassword);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@otp", otp);

                int result = cmd.ExecuteNonQuery();

                if (result > 0)
                {
                    lblMsg.Text = "Password reset successful!";
                }
                else
                {
                    lblMsg.Text = "Invalid or expired OTP.";
                }
            }
        }

        private void SendOTP(string email, string otp)
        {
            MailMessage mail = new MailMessage();
            mail.To.Add(email);
            mail.From = new MailAddress("your-email@gmail.com");
            mail.Subject = "Your OTP Code";
            mail.Body = "Your OTP is: " + otp;

            SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
            smtp.Credentials = new NetworkCredential("your-email@gmail.com", "your-app-password");
            smtp.EnableSsl = true;

            smtp.Send(mail);
        }
    }
}