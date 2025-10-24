using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace claimsApp
{
    public partial class LecturerCredentialsEntry : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Initialize form data if needed
                if (Session["UserCredentials"] != null)
                {
                    LoadExistingData();
                }
            }
        }

        protected void btnSaveDraft_Click(object sender, EventArgs e)
        {
            // Save form data as draft
            if (SaveCredentialsData(false))
            {
                ShowMessage("Credentials saved as draft successfully.", "success");
            }
            else
            {
                ShowMessage("Error saving credentials. Please try again.", "error");
            }
        }

        protected void btnSaveContinue_Click(object sender, EventArgs e)
        {
            if (ValidateForm())
            {
                // Save form data and continue to next step
                if (SaveCredentialsData(true))
                {
                    Response.Redirect("~/SubmitClaims.aspx");
                }
                else
                {
                    ShowMessage("Error saving credentials. Please try again.", "error");
                }
            }
            else
            {
                ShowMessage("Please fill in all required fields.", "error");
            }
        }

        protected void btnBackToLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Login.aspx");
        }

        private bool ValidateForm()
        {
            // Basic validation for required fields
            if (string.IsNullOrEmpty(ddlTitle.SelectedValue) ||
                string.IsNullOrEmpty(txtFullName.Text.Trim()) ||
                string.IsNullOrEmpty(txtEmail.Text.Trim()) ||
                string.IsNullOrEmpty(txtEmployeeNumber.Text.Trim()) ||
                string.IsNullOrEmpty(txtStartDate.Text) ||
                string.IsNullOrEmpty(ddlDepartment.SelectedValue) ||
                string.IsNullOrEmpty(ddlPosition.SelectedValue) ||
                string.IsNullOrEmpty(ddlQualification.SelectedValue))
            {
                return false;
            }

            // Email validation
            try
            {
                var addr = new System.Net.Mail.MailAddress(txtEmail.Text);
                if (addr.Address != txtEmail.Text)
                    return false;
            }
            catch
            {
                return false;
            }

            return true;
        }

        private bool SaveCredentialsData(bool isComplete)
        {
            try
            {
                // Save data to session or database
                var credentialsData = new
                {
                    Title = ddlTitle.SelectedValue,
                    FullName = txtFullName.Text.Trim(),
                    Email = txtEmail.Text.Trim(),
                    Phone = txtPhone.Text.Trim(),
                    EmployeeNumber = txtEmployeeNumber.Text.Trim(),
                    StartDate = txtStartDate.Text,
                    Department = ddlDepartment.SelectedValue,
                    Position = ddlPosition.SelectedValue,
                    Qualification = ddlQualification.SelectedValue,
                    Specialization = txtSpecialization.Text.Trim(),
                    IsComplete = isComplete,
                    LastUpdated = DateTime.Now
                };

                // Save to session
                Session["UserCredentials"] = credentialsData;

                // In a real application, save to database
                // return SaveToDatabase(credentialsData);

                return true;
            }
            catch (Exception ex)
            {
                // Log error
                System.Diagnostics.Debug.WriteLine($"Error saving credentials: {ex.Message}");
                return false;
            }
        }

        private void LoadExistingData()
        {
            // Load existing data from session
            if (Session["UserCredentials"] != null)
            {
                // This would typically involve casting and setting control values
                // For now, this is a placeholder for data loading logic
            }
        }

        private void ShowMessage(string message, string type)
        {
            // Implement notification logic
            string script = $@"<script type='text/javascript'>
                alert('{message}');
            </script>";
            ScriptManager.RegisterStartupScript(this, GetType(), "showMessage", script, false);
        }
    }
}