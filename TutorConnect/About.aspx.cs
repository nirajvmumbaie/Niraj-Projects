using System;
using System.Collections.Generic;
using System.Web.UI;

namespace TutorConnect
{
    public partial class About : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindSkills();
            }
        }

        private void BindSkills()
        {
            var skills = new List<TutorSkill>
            {
                new TutorSkill
                {
                    Title = "Clear Communication",
                    Color = "#1B3C53",
                    Icon  = "<svg class=\"w-4 h-4\" fill=\"none\" stroke=\"white\" stroke-width=\"2\" viewBox=\"0 0 24 24\"><path stroke-linecap=\"round\" stroke-linejoin=\"round\" d=\"M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z\"/></svg>"
                },
                new TutorSkill
                {
                    Title = "Subject Mastery",
                    Color = "#1B3C53",
                    Icon  = "<svg class=\"w-4 h-4\" fill=\"none\" stroke=\"white\" stroke-width=\"2\" viewBox=\"0 0 24 24\"><path stroke-linecap=\"round\" stroke-linejoin=\"round\" d=\"M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z\"/></svg>"
                },
                new TutorSkill
                {
                    Title = "Student Empathy",
                    Color = "#1B3C53",
                    Icon  = "<svg class=\"w-4 h-4\" fill=\"none\" stroke=\"white\" stroke-width=\"2\" viewBox=\"0 0 24 24\"><path stroke-linecap=\"round\" stroke-linejoin=\"round\" d=\"M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z\"/></svg>"
                },
                new TutorSkill
                {
                    Title = "Structured Planning",
                    Color = "#1B3C53",
                    Icon  = "<svg class=\"w-4 h-4\" fill=\"none\" stroke=\"white\" stroke-width=\"2\" viewBox=\"0 0 24 24\"><path stroke-linecap=\"round\" stroke-linejoin=\"round\" d=\"M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01\"/></svg>"
                },
                new TutorSkill
                {
                    Title = "Adaptive Teaching",
                    Color = "#234C6A",
                    Icon  = "<svg class=\"w-4 h-4\" fill=\"none\" stroke=\"white\" stroke-width=\"2\" viewBox=\"0 0 24 24\"><path stroke-linecap=\"round\" stroke-linejoin=\"round\" d=\"M12 6V4m0 2a2 2 0 100 4m0-4a2 2 0 110 4m-6 8a2 2 0 100-4m0 4a2 2 0 110-4m0 4v2m0-6V4m6 6v10m6-2a2 2 0 100-4m0 4a2 2 0 110-4m0 4v2m0-6V4\"/></svg>"
                },
                new TutorSkill
                {
                    Title = "Live Engagement",
                    Color = "#234C6A",
                    Icon  = "<svg class=\"w-4 h-4\" fill=\"none\" stroke=\"white\" stroke-width=\"2\" viewBox=\"0 0 24 24\"><path stroke-linecap=\"round\" stroke-linejoin=\"round\" d=\"M15 10l4.553-2.069A1 1 0 0121 8.845v6.31a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z\"/></svg>"
                },
                new TutorSkill
                {
                    Title = "Goal Tracking",
                    Color = "#234C6A",
                    Icon  = "<svg class=\"w-4 h-4\" fill=\"none\" stroke=\"white\" stroke-width=\"2\" viewBox=\"0 0 24 24\"><path stroke-linecap=\"round\" stroke-linejoin=\"round\" d=\"M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z\"/></svg>"
                },
                new TutorSkill
                {
                    Title = "Instant Feedback",
                    Color = "#234C6A",
                    Icon  = "<svg class=\"w-4 h-4\" fill=\"none\" stroke=\"white\" stroke-width=\"2\" viewBox=\"0 0 24 24\"><path stroke-linecap=\"round\" stroke-linejoin=\"round\" d=\"M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z\"/></svg>"
                }
            };

            rptSkills.DataSource = skills;
            rptSkills.DataBind();
        }

        protected void btnStudentLogin_Click(object sender, EventArgs e) => Response.Redirect("StudentLogin");
        protected void btnTutorLogin_Click(object sender, EventArgs e) => Response.Redirect("TutorLogin");
        protected void btnFindTutor_Click(object sender, EventArgs e) => Response.Redirect("FindTutors");
        protected void btnBecomeTutor_Click(object sender, EventArgs e) => Response.Redirect("TutorLogin");
    }

    public class TutorSkill
    {
        public string Title { get; set; }
        public string Color { get; set; }
        public string Icon { get; set; }
    }
}