using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace claimsApp
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Set welcome message
                if (Session["UserName"] != null)
                {
                    lblWelcome.Text = $"Welcome, {Session["UserName"]}";
                }
                else
                {
                    lblWelcome.Text = "Welcome, Guest";
                }

                // Highlight current page in navigation
                HighlightCurrentPage();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Clear session and redirect to login
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }

        private void HighlightCurrentPage()
        {
            try
            {
                string currentPage = System.IO.Path.GetFileName(Request.Url.AbsolutePath).ToLower();

                // Find the portalNavbar container first
                Control navbar = FindControlRecursive(Page, "portalNavbar");

                if (navbar != null)
                {
                    // Remove active class from all navigation links first
                    RemoveActiveClass(navbar);

                    // Add active class to current page based on URL
                    string pageName = currentPage.Replace(".aspx", "").ToLower();

                    switch (pageName)
                    {
                        case "lecturer_credentials_entry":
                        case "entercredentials":
                            SetActiveLink(navbar, "Enter Credentials");
                            break;
                        case "submitclaims":
                            SetActiveLink(navbar, "Submit Claims");
                            break;
                        case "myclaims":
                            SetActiveLink(navbar, "My Claims");
                            break;
                        case "documents":
                            SetActiveLink(navbar, "Documents");
                            break;
                        case "programmanager":
                            SetActiveLink(navbar, "Program Manager");
                            break;
                        case "programcoordinator":
                            SetActiveLink(navbar, "Program Coordinator");
                            break;
                        case "default":
                        case "":
                            SetActiveLink(navbar, "Home");
                            break;
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error but don't break the page
                System.Diagnostics.Debug.WriteLine($"Error highlighting current page: {ex.Message}");
            }
        }

        private Control FindControlRecursive(Control root, string id)
        {
            if (root.ID == id)
                return root;

            foreach (Control control in root.Controls)
            {
                Control found = FindControlRecursive(control, id);
                if (found != null)
                    return found;
            }
            return null;
        }

        private void RemoveActiveClass(Control parent)
        {
            foreach (Control control in parent.Controls)
            {
                if (control is System.Web.UI.HtmlControls.HtmlAnchor anchor)
                {
                    anchor.Attributes["class"] = anchor.Attributes["class"]?.Replace(" active", "") ?? "";
                }
                else if (control is LinkButton linkButton)
                {
                    linkButton.CssClass = linkButton.CssClass?.Replace(" active", "") ?? "";
                }

                // Recursively check child controls
                if (control.HasControls())
                {
                    RemoveActiveClass(control);
                }
            }
        }

        private void SetActiveLink(Control parent, string linkText)
        {
            foreach (Control control in parent.Controls)
            {
                if (control is System.Web.UI.HtmlControls.HtmlAnchor anchor)
                {
                    if (anchor.InnerText.Contains(linkText))
                    {
                        anchor.Attributes["class"] = (anchor.Attributes["class"] ?? "") + " active";
                        return;
                    }
                }
                else if (control is LinkButton linkButton)
                {
                    if (linkButton.Text.Contains(linkText))
                    {
                        linkButton.CssClass = (linkButton.CssClass ?? "") + " active";
                        return;
                    }
                }

                // Recursively check child controls
                if (control.HasControls())
                {
                    SetActiveLink(control, linkText);
                }
            }
        }
    }
}