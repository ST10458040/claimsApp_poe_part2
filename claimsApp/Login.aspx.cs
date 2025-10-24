using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace claimsApp
{
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLecturer_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/LecturerDashboard.aspx");
        }

        protected void btnCoordinator_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/CoordinatorDashboard.aspx");
        }

        protected void btnManager_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/ManagerDashboard.aspx");
        }

        protected void btnAdmin_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/AdminDashboard.aspx");
        }
    }
}
