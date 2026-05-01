using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace TutorConnect.Student
{
    public partial class StudentLogin : Page
    {
        private string _conn = ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Text = "";
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                lblMessage.Text = "Please enter Email and Password.";
                return;
            }

            using (SqlConnection con = new SqlConnection(_conn))
            {
                string query = "SELECT StudentId, FullName FROM Students WHERE Email=@Email AND Password=@Password";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Password", password);

                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        Session["StudentId"] = dr["StudentId"].ToString();
                        Session["StudentName"] = dr["FullName"].ToString();

                        Response.Redirect("StudentDashboard.aspx");
                    }
                    else
                    {
                        lblMessage.Text = "Invalid Email or Password.";
                    }
                }
            }
        }
    }
}