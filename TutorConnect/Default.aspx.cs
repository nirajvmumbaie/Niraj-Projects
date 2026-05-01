using System;
using System.Web.UI;

namespace TutorConnect
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Add page load logic here if needed
        }

        protected void btnStudentLogin_Click(object sender, EventArgs e) => Response.Redirect("StudentLogin");
        protected void btnTutorLogin_Click(object sender, EventArgs e) => Response.Redirect("TutorLogin");
        protected void btnFindTutors_Click(object sender, EventArgs e) => Response.Redirect("FindTutors");
        protected void btnBecomeTutor_Click(object sender, EventArgs e) => Response.Redirect("TutorLogin");
        protected void btnGetStarted_Click(object sender, EventArgs e) => Response.Redirect("StudentLogin");
        protected void btnRegisterTutor_Click(object sender, EventArgs e) => Response.Redirect("TutorLogin");
    }
}