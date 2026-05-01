using System;
using System.Web;
using System.Web.UI;

namespace TutorConnect
{
    public partial class StudentLogout : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Clear all session data
            Session.Clear();
            Session.Abandon();

            // Expire all cookies
            if (Request.Cookies != null)
            {
                foreach (string cookieName in Request.Cookies.AllKeys)
                {
                    HttpCookie cookie = new HttpCookie(cookieName);
                    cookie.Expires = DateTime.Now.AddDays(-1);
                    Response.Cookies.Add(cookie);
                }
            }

            // Clear forms authentication ticket if used
            System.Web.Security.FormsAuthentication.SignOut();
        }
    }
}