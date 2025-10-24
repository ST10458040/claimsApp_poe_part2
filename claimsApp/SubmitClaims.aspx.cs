using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace claimsApp
{
    public partial class SubmitClaims : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                InitializeForm();
                CalculateTotalAmount();
            }
        }

        private void InitializeForm()
        {
            // Set current date as default for program date
            txtProgramDate.Text = DateTime.Now.ToString("yyyy-MM-dd");

            // Load lecturer information from session or database
            LoadLecturerInfo();
        }

        private void LoadLecturerInfo()
        {
            // Load from session or database
            if (Session["UserCredentials"] != null)
            {
                // Set lecturer name and employee number from session
                // For now, using default values from the design
            }
        }

        protected void txtTotalHours_TextChanged(object sender, EventArgs e)
        {
            CalculateTotalAmount();
        }

        private void CalculateTotalAmount()
        {
            try
            {
                if (double.TryParse(txtTotalHours.Text, out double hours) && hours > 0)
                {
                    double hourlyRate = 45.00; // Default rate
                    double totalAmount = hours * hourlyRate;

                    txtTotalAmount.Text = $"$ {totalAmount:F2}";
                    lblSummaryHours.Text = hours.ToString("F1");
                    lblSummaryAmount.Text = $"${totalAmount:F2}";
                }
                else
                {
                    txtTotalAmount.Text = "$ 0.00";
                    lblSummaryHours.Text = "0.0";
                    lblSummaryAmount.Text = "$0.00";
                }
            }
            catch (Exception ex)
            {
                // Handle calculation error
                ShowMessage("Error calculating total amount. Please check your input.", "error");
            }
        }

        protected void btnSaveDraft_Click(object sender, EventArgs e)
        {
            if (SaveClaimData(false))
            {
                ShowMessage("Claim saved as draft successfully.", "success");
            }
            else
            {
                ShowMessage("Error saving claim draft. Please try again.", "error");
            }
        }

        protected void btnNextDocuments_Click(object sender, EventArgs e)
        {
            if (ValidateClaimForm())
            {
                if (SaveClaimData(true))
                {
                    Response.Redirect("~/SubmitDocuments.aspx");
                }
                else
                {
                    ShowMessage("Error saving claim. Please try again.", "error");
                }
            }
            else
            {
                ShowMessage("Please fill in all required fields.", "error");
            }
        }

        protected void btnDuplicateLast_Click(object sender, EventArgs e)
        {
            // Load data from last claim
            LoadLastClaimData();
            ShowMessage("Last claim data loaded successfully.", "success");
        }

        protected void btnLoadTemplate_Click(object sender, EventArgs e)
        {
            // Load template data
            ShowMessage("Template loaded successfully.", "success");
        }

        protected void btnViewMyClaims_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/MyClaims.aspx");
        }

        private bool ValidateClaimForm()
        {
            // Validate required fields
            if (string.IsNullOrEmpty(ddlModule.SelectedValue) ||
                string.IsNullOrEmpty(txtProgramDate.Text) ||
                string.IsNullOrEmpty(ddlPhaseType.SelectedValue) ||
                string.IsNullOrEmpty(txtTotalHours.Text) ||
                !double.TryParse(txtTotalHours.Text, out double hours) ||
                hours < 0.5 || hours > 40)
            {
                return false;
            }

            return true;
        }

        private bool SaveClaimData(bool isComplete)
        {
            try
            {
                var claimData = new
                {
                    LecturerName = txtLecturerName.Text,
                    EmployeeNumber = txtEmployeeNumber.Text,
                    Module = ddlModule.SelectedValue,
                    ModuleText = ddlModule.SelectedItem.Text,
                    ProgramDate = txtProgramDate.Text,
                    PhaseType = ddlPhaseType.SelectedValue,
                    PhaseTypeText = ddlPhaseType.SelectedItem.Text,
                    TotalHours = txtTotalHours.Text,
                    HourlyRate = "45.00",
                    TotalAmount = txtTotalAmount.Text.Replace("$ ", ""),
                    Description = txtDescription.Text,
                    Status = isComplete ? "Submitted" : "Draft",
                    CreatedDate = DateTime.Now,
                    IsComplete = isComplete
                };

                // Save to session
                Session["CurrentClaim"] = claimData;

                // In real application, save to database
                // return SaveClaimToDatabase(claimData);

                return true;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error saving claim: {ex.Message}");
                return false;
            }
        }

        private void LoadLastClaimData()
        {
            // Load data from last submitted claim
            // This would typically come from a database
            // For now, we'll set some sample data
            ddlModule.SelectedValue = "CS101";
            ddlPhaseType.SelectedValue = "Lecture";
            txtTotalHours.Text = "3.0";
            CalculateTotalAmount();
        }

        private void ShowMessage(string message, string type)
        {
            string script = $@"<script type='text/javascript'>
                alert('{message}');
            </script>";
            ScriptManager.RegisterStartupScript(this, GetType(), "showMessage", script, false);
        }
    }
}