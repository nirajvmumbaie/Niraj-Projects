using System;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;

namespace TutorConnect
{
    public partial class StudentResources : Page
    {
        private string connectionString = System.Configuration.ConfigurationManager
                                            .ConnectionStrings["DB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["StudentId"] == null)
            {
                Response.Redirect("StudentLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadStudentInfo();
                LoadResources();
            }
        }

        private void LoadStudentInfo()
        {
            if (Session["StudentName"] != null)
            {
                string name = Session["StudentName"].ToString();
                lblStudentName.Text = name;
                lblInitial.Text = name.Length > 0 ? name[0].ToString().ToUpper() : "S";
            }
        }

        private void LoadResources()
        {
            int studentId = Convert.ToInt32(Session["StudentId"]);

            string query = @"
                SELECT [Id], [StudentId], [Title], [ResourceLink], [AssignedBy], [AssignedDate]
                FROM [dbo].[StudentResources]
                WHERE [StudentId] = @StudentId
                ORDER BY [AssignedDate] DESC";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                cmd.Parameters.AddWithValue("@StudentId", studentId);

                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count == 0)
                {
                    pnlEmpty.Visible = true;
                    rptResources.Visible = false;
                }
                else
                {
                    rptResources.DataSource = dt;
                    rptResources.DataBind();

                    lblTotalResources.Text = dt.Rows.Count.ToString();

                    lblTotalTutors.Text = dt.AsEnumerable()
                                           .Select(r => r["AssignedBy"].ToString())
                                           .Distinct()
                                           .Count()
                                           .ToString();

                    DateTime latest = dt.AsEnumerable()
                                       .Max(r => Convert.ToDateTime(r["AssignedDate"]));

                    lblLatestDate.Text = latest.ToString("MMM dd");
                }
            }
        }
    }
}