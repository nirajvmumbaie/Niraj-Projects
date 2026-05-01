using System;

namespace TutorConnect
{
    public partial class Success : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Prevent direct access
                if (Session["TransactionId"] == null || Session["Amount"] == null)
                {
                    Response.Redirect("StudentDashboard.aspx");
                    return;
                }

                lblTransactionId.Text = Session["TransactionId"].ToString();
                lblAmount.Text = Session["Amount"].ToString();

                // Clear sensitive session data
                Session.Remove("TransactionId");
                Session.Remove("Amount");
            }
        }

        protected void btnDashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("StudentDashboard.aspx");
        }
    }
}
