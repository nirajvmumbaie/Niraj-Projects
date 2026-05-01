using System;
using System.Net;
using System.Net.Mail;
using System.Web.UI;

namespace TutorConnect
{
    public partial class Contact : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlSuccess.Visible = false;
                pnlError.Visible = false;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string role = ddlRole.SelectedValue;
            string subject = txtSubject.Text.Trim();
            string message = txtMessage.Text.Trim();

            try
            {
                SendContactEmail(name, email, phone, role, subject, message);
                // Optional: SaveToDatabase(name, email, phone, role, subject, message);

                pnlSuccess.Visible = true;
                pnlError.Visible = false;
                ClearForm();
            }
            catch (Exception ex)
            {
                pnlError.Visible = true;
                pnlSuccess.Visible = false;
                lblErrorMsg.Text = ex.Message;
            }
        }

        private void SendContactEmail(string name, string email, string phone,
                                      string role, string subject, string message)
        {
            string smtpHost = "smtp.gmail.com";
            int smtpPort = 587;
            string smtpUser = "your-email@gmail.com";    // ← Replace
            string smtpPass = "your-app-password";       // ← Replace
            string toEmail = "admin@tutorconnect.in";   // ← Replace

            string body = $@"
            <html><body style='font-family:DM Sans,Arial,sans-serif;color:#1a2a35;'>
                <div style='max-width:560px;margin:0 auto;border:1px solid #d0dce4;border-radius:12px;overflow:hidden;'>
                    <div style='background:linear-gradient(135deg,#1B3C53,#234C6A);padding:24px 28px;'>
                        <h2 style='color:#fff;margin:0;font-size:18px;'>New Contact Message — TutorConnect</h2>
                    </div>
                    <div style='padding:28px;'>
                        <table width='100%' cellpadding='8' cellspacing='0' style='font-size:13px;border-collapse:collapse;'>
                            <tr><td style='color:#6b8393;width:120px;'>Name</td><td style='font-weight:600;'>{name}</td></tr>
                            <tr style='background:#f8fafc;'><td style='color:#6b8393;'>Email</td><td><a href='mailto:{email}' style='color:#1B3C53;'>{email}</a></td></tr>
                            <tr><td style='color:#6b8393;'>Phone</td><td>{(string.IsNullOrEmpty(phone) ? "Not provided" : phone)}</td></tr>
                            <tr style='background:#f8fafc;'><td style='color:#6b8393;'>Role</td><td>{role}</td></tr>
                            <tr><td style='color:#6b8393;'>Subject</td><td><strong>{subject}</strong></td></tr>
                        </table>
                        <div style='margin-top:16px;background:#f8fafc;border-left:3px solid #456882;padding:14px 16px;border-radius:0 8px 8px 0;font-size:13px;line-height:1.7;'>
                            {message}
                        </div>
                    </div>
                    <div style='padding:14px 28px;border-top:1px solid #d0dce4;font-size:11px;color:#9baab4;'>
                        Sent via TutorConnect Contact Form &bull; {DateTime.Now:dd MMM yyyy, hh:mm tt}
                    </div>
                </div>
            </body></html>";

            using (var mail = new MailMessage())
            {
                mail.From = new MailAddress(smtpUser, "TutorConnect Contact");
                mail.To.Add(toEmail);
                mail.ReplyToList.Add(new MailAddress(email, name));
                mail.Subject = $"[TutorConnect] {subject}";
                mail.Body = body;
                mail.IsBodyHtml = true;

                using (var smtp = new SmtpClient(smtpHost, smtpPort))
                {
                    smtp.Credentials = new NetworkCredential(smtpUser, smtpPass);
                    smtp.EnableSsl = true;
                    smtp.Send(mail);
                }
            }
        }

        private void ClearForm()
        {
            txtName.Text = string.Empty;
            txtEmail.Text = string.Empty;
            txtPhone.Text = string.Empty;
            ddlRole.SelectedIndex = 0;
            txtSubject.Text = string.Empty;
            txtMessage.Text = string.Empty;
        }

        // Nav button handlers
        protected void btnStudentLogin_Click(object sender, EventArgs e) => Response.Redirect("StudentLogin");
        protected void btnTutorLogin_Click(object sender, EventArgs e) => Response.Redirect("TutorLogin");
        protected void btnFindTutors_Click(object sender, EventArgs e) => Response.Redirect("FindTutor");
        protected void btnBecomeTutor_Click(object sender, EventArgs e) => Response.Redirect("TutorLogin");
    }
}