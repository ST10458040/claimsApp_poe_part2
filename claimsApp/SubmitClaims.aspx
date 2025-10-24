<%@ Page Title="Submit Claims" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SubmitClaims.aspx.cs" Inherits="claimsApp.SubmitClaims" %>

<asp:Content ID="ContentHeader" ContentPlaceHolderID="ContentHeader" runat="server">
    <div class="content-header">
        <h2>Submit New Claim</h2>
        <p class="lead">Enter your claim details and upload supporting documents</p>
    </div>
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item"><a runat="server" href="~/">Home</a></li>
    <li class="breadcrumb-item active">Submit Claims</li>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .claim-progress {
            background: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 30px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .progress-steps {
            display: flex;
            justify-content: space-between;
            position: relative;
        }
        .progress-steps::before {
            content: '';
            position: absolute;
            top: 20px;
            left: 10%;
            right: 10%;
            height: 2px;
            background: #e9ecef;
            z-index: 1;
        }
        .step {
            text-align: center;
            position: relative;
            z-index: 2;
            flex: 1;
        }
        .step-circle {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: #6c757d;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 10px;
            font-weight: bold;
        }
        .step.active .step-circle {
            background: #3498db;
        }
        .step-label {
            font-size: 0.875rem;
            color: #6c757d;
            font-weight: 500;
        }
        .step.active .step-label {
            color: #3498db;
        }
        .form-section {
            background: white;
            padding: 25px;
            border-radius: 8px;
            margin-bottom: 25px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            border-left: 4px solid #3498db;
        }
        .section-title {
            color: #2c3e50;
            border-bottom: 1px solid #e9ecef;
            padding-bottom: 10px;
            margin-bottom: 20px;
            font-size: 1.25rem;
            font-weight: 600;
        }
        .auto-filled {
            background-color: #e8f4fd;
            border: 1px solid #b6d7f2;
        }
        .help-text {
            font-size: 0.875rem;
            color: #6c757d;
            font-style: italic;
            margin-top: 5px;
        }
        .required::after {
            content: " *";
            color: #e74c3c;
        }
        .claim-summary {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border: 1px solid #dee2e6;
            border-radius: 8px;
            padding: 20px;
        }
        .summary-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            padding-bottom: 10px;
            border-bottom: 1px solid #dee2e6;
        }
        .summary-label {
            font-weight: 600;
            color: #495057;
        }
        .summary-value {
            font-weight: 700;
            color: #2c3e50;
        }
        .quick-actions {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .action-btn {
            width: 100%;
            margin-bottom: 10px;
            text-align: left;
            padding: 12px 15px;
        }
        .help-section {
            background: #e8f4fd;
            border: 1px solid #b6d7f2;
            border-radius: 8px;
            padding: 20px;
            margin-top: 20px;
        }
        .pro-tip {
            background: #fff3cd;
            border: 1px solid #ffeaa7;
            border-radius: 6px;
            padding: 15px;
            margin-bottom: 15px;
        }
        .currency-display {
            background-color: #f8f9fa;
            font-weight: 600;
            color: #495057;
        }
    </style>

    <div class="row">
        <!-- Left Column - Main Form -->
        <div class="col-lg-8">
            <!-- Progress Steps -->
            <div class="claim-progress">
                <div class="progress-steps">
                    <div class="step active">
                        <div class="step-circle">1</div>
                        <div class="step-label">Claim Details</div>
                    </div>
                    <div class="step">
                        <div class="step-circle">2</div>
                        <div class="step-label">Documents</div>
                    </div>
                    <div class="step">
                        <div class="step-circle">3</div>
                        <div class="step-label">Review & Submit</div>
                    </div>
                </div>
            </div>

            <!-- Lecturer Information -->
            <div class="form-section">
                <h4 class="section-title">Lecturer Information</h4>
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="required">Lecturer Name</label>
                            <asp:TextBox ID="txtLecturerName" runat="server" CssClass="form-control auto-filled" 
                                        ReadOnly="true" Text="Dr. John Smith"></asp:TextBox>
                            <div class="help-text">Auto-filled from your profile</div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label class="required">Employee Number</label>
                            <asp:TextBox ID="txtEmployeeNumber" runat="server" CssClass="form-control auto-filled" 
                                        ReadOnly="true" Text="EMP-2024-001"></asp:TextBox>
                            <div class="help-text">Your institutional employee ID</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Claim Details -->
            <div class="form-section">
                <h4 class="section-title">Claim Details</h4>
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="ddlModule" class="required">Module/Course</label>
                            <asp:DropDownList ID="ddlModule" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Select a module..." Value=""></asp:ListItem>
                                <asp:ListItem Text="Computer Science 101" Value="CS101"></asp:ListItem>
                                <asp:ListItem Text="Advanced Programming" Value="CS201"></asp:ListItem>
                                <asp:ListItem Text="Database Systems" Value="CS301"></asp:ListItem>
                                <asp:ListItem Text="Web Development" Value="CS401"></asp:ListItem>
                                <asp:ListItem Text="Software Engineering" Value="CS501"></asp:ListItem>
                            </asp:DropDownList>
                            <div class="help-text">Select the module you taught</div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="txtProgramDate" class="required">Program Date</label>
                            <asp:TextBox ID="txtProgramDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            <div class="help-text">Date of teaching activity</div>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="ddlPhaseType" class="required">Phase/Type</label>
                            <asp:DropDownList ID="ddlPhaseType" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Select phase/type..." Value=""></asp:ListItem>
                                <asp:ListItem Text="Lecture" Value="Lecture"></asp:ListItem>
                                <asp:ListItem Text="Tutorial" Value="Tutorial"></asp:ListItem>
                                <asp:ListItem Text="Lab Session" Value="Lab"></asp:ListItem>
                                <asp:ListItem Text="Workshop" Value="Workshop"></asp:ListItem>
                                <asp:ListItem Text="Consultation" Value="Consultation"></asp:ListItem>
                                <asp:ListItem Text="Exam Supervision" Value="Exam"></asp:ListItem>
                            </asp:DropDownList>
                            <div class="help-text">Type of teaching activity</div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="txtTotalHours" class="required">Total Hours</label>
                            <asp:TextBox ID="txtTotalHours" runat="server" CssClass="form-control" TextMode="Number"
                                        step="0.5" min="0.5" max="40" placeholder="0.0" OnTextChanged="txtTotalHours_TextChanged" AutoPostBack="true"></asp:TextBox>
                            <div class="help-text">Hours worked (0.5 - 40 hours)</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Payment Information -->
            <div class="form-section">
                <h4 class="section-title">Payment Information</h4>
                <div class="row">
                    <div class="col-md-4">
                        <div class="form-group">
                            <label for="txtHourlyRate" class="required">Hourly Rate (USD)</label>
                            <asp:TextBox ID="txtHourlyRate" runat="server" CssClass="form-control" Text="45.00" ReadOnly="true"></asp:TextBox>
                            <div class="help-text">Standard rate: $45.00/hour</div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="form-group">
                            <label>Total Amount (USD)</label>
                            <asp:TextBox ID="txtTotalAmount" runat="server" CssClass="form-control currency-display" 
                                        ReadOnly="true" Text="$ 0.00"></asp:TextBox>
                            <div class="help-text">Auto-calculated: Hours × Rate</div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="form-group">
                            <label>Currency</label>
                            <asp:TextBox ID="txtCurrency" runat="server" CssClass="form-control" ReadOnly="true" Text="USD - US Dollar"></asp:TextBox>
                            <div class="help-text">Default institutional currency</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Additional Information -->
            <div class="form-section">
                <h4 class="section-title">Additional Information</h4>
                <div class="form-group">
                    <label for="txtDescription">Description/Notes (Optional)</label>
                    <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" 
                                Rows="4" placeholder="Add any additional details about this claim..."></asp:TextBox>
                    <div class="help-text">Provide any relevant details or special circumstances</div>
                </div>
            </div>

            <!-- Action Buttons -->
            <div class="row mt-4">
                <div class="col-12">
                    <asp:Button ID="btnSaveDraft" runat="server" Text="Save Draft" CssClass="btn btn-secondary btn-portal me-2" OnClick="btnSaveDraft_Click" />
                    <asp:Button ID="btnNextDocuments" runat="server" Text="Next: Add Documents" CssClass="btn btn-primary btn-portal" OnClick="btnNextDocuments_Click" />
                </div>
            </div>
        </div>

        <!-- Right Column - Summary and Actions -->
        <div class="col-lg-4">
            <!-- Claim Summary -->
            <div class="claim-summary mb-4">
                <h5 class="text-center mb-3">Claim Summary</h5>
                <div class="summary-item">
                    <span class="summary-label">Status:</span>
                    <span class="summary-value text-warning">Draft</span>
                </div>
                <div class="summary-item">
                    <span class="summary-label">Total Hours:</span>
                    <span class="summary-value">
                        <asp:Label ID="lblSummaryHours" runat="server" Text="0.0"></asp:Label>
                    </span>
                </div>
                <div class="summary-item">
                    <span class="summary-label">Hourly Rate:</span>
                    <span class="summary-value">$45.00</span>
                </div>
                <div class="summary-item">
                    <span class="summary-label">Total Amount:</span>
                    <span class="summary-value text-success">
                        <asp:Label ID="lblSummaryAmount" runat="server" Text="$0.00"></asp:Label>
                    </span>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="quick-actions mb-4">
                <h6 class="mb-3">Quick Actions</h6>
                <asp:Button ID="btnDuplicateLast" runat="server" Text="Duplicate Last Claim" 
                           CssClass="btn btn-outline-primary action-btn" OnClick="btnDuplicateLast_Click" />
                <asp:Button ID="btnLoadTemplate" runat="server" Text="Load Template" 
                           CssClass="btn btn-outline-secondary action-btn" OnClick="btnLoadTemplate_Click" />
                <asp:Button ID="btnViewMyClaims" runat="server" Text="View My Claims" 
                           CssClass="btn btn-outline-info action-btn" OnClick="btnViewMyClaims_Click" />
            </div>

            <!-- Help & Tips -->
            <div class="help-section">
                <div class="pro-tip">
                    <strong>💡 Pro Tip</strong><br />
                    Save your claim as a draft to continue later. All your progress will be preserved.
                </div>
                
                <div class="mb-3">
                    <strong>📎 Required Documents</strong><br />
                    You'll need to upload supporting documents in the next step.
                </div>
                
                <div>
                    <strong>⏱️ Processing Time</strong><br />
                    Claims are typically processed within 3-5 business days.
                </div>
            </div>
        </div>
    </div>
</asp:Content>