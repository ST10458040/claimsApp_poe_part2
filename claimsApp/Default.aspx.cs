using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace claimsApp
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Automatically check user session on page load
            CheckUser();
        }

        // Check user session and navigate based on the role
        private void CheckUser()
        {
            var session = HttpContext.Current.Session["UserSession"] as UserSession; // Assume UserSession is a class holding user data

            if (session != null)
            {
                string role = session.Role; // Assume Role is a property of UserSession
                NavigateByRole(role);
            }
        }

        // Handle the navigation based on the user's role
        private void NavigateByRole(string role)
        {
            switch (role.ToLower())
            {
                case "lecturer":
                    Response.Redirect("/lecturer/credentials");
                    break;
                case "coordinator":
                case "manager":
                    Response.Redirect("/dashboard");
                    break;
                case "admin":
                    Response.Redirect("/admin");
                    break;
                default:
                    // Handle unknown roles or unauthenticated users
                    Response.Redirect("/login");
                    break;
            }
        }

        // Handles the 'Get Started' button click
        protected void btnGetStarted_Click(object sender, EventArgs e)
        {
            Response.Redirect("/login");
        }

        // Handles the 'Sign In' button click
        protected void btnSignIn_Click(object sender, EventArgs e)
        {
            Response.Redirect("/login");
        }
    }

    // User session example, you would have this based on how you authenticate users
    public class UserSession
    {
        public string Role { get; set; }
        public string UserName { get; set; }
        public string Email { get; set; }
    }
}
