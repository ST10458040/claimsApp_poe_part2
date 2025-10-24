<%@ Page Title="Enter Credentials" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="lecturer_credentials_entry.aspx.cs" Inherits="claimsApp.LecturerCredentialsEntry" %>

<asp:Content ID="ContentHeader" ContentPlaceHolderID="ContentHeader" runat="server">
    <div class="content-header">
        <h2>Personal & Employment Details</h2>
        <p class="lead">Please provide your personal information and employment details to set up your lecturer profile. This information will be used for all future claim submissions.</p>
    </div>
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item"><a runat="server" href="~/">Home</a></li>
    <li class="breadcrumb-item active">Enter Credentials</li>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .form-section {
            margin-bottom: 30px;
            padding: 20px;
            border: 1px solid #e9ecef;
            border-radius: 8px;
            background-color: #f8f9fa;
        }
        .form-section h3 {
            color: #2c3e50;
            border-bottom: 2px solid #3498db;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 8px;
        }
        .required::after {
            content: " *";
            color: #e74c3c;
        }
        .help-text {
            font-size: 0.875rem;
            color: #6c757d;
            font-style: italic;
            margin-top: 5px;
        }
        .form-control {
            border: 1px solid #ced4da;
            border-radius: 4px;
            padding: 8px 12px;
        }
        .btn-portal {
            padding: 10px 25px;
            font-weight: 600;
            border-radius: 4px;
        }
        .section-divider {
            border-top: 1px solid #dee2e6;
            margin: 30px 0;
            padding-top: 20px;
        }
    </style>

    <div class="row">
        <div class="col-12">
            <!-- Personal Information Section -->
            <div class="form-section">
                <h3>Personal Information</h3>
                
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="ddlTitle" class="required">Title</label>
                            <asp:DropDownList ID="ddlTitle" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Select Title" Value=""></asp:ListItem>
                                <asp:ListItem Text="Professor" Value="Professor"></asp:ListItem>
                                <asp:ListItem Text="Associate Professor" Value="Associate Professor"></asp:ListItem>
                                <asp:ListItem Text="Assistant Professor" Value="Assistant Professor"></asp:ListItem>
                                <asp:ListItem Text="Dr" Value="Dr"></asp:ListItem>
                                <asp:ListItem Text="Mr" Value="Mr"></asp:ListItem>
                                <asp:ListItem Text="Ms" Value="Ms"></asp:ListItem>
                            </asp:DropDownList>
                            <div class="help-text">Your preferred professional title</div>
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="txtFullName" class="required">Full Name</label>
                            <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Enter your full name"></asp:TextBox>
                            <div class="help-text">Enter your full name as it appears on official documents</div>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="txtEmail" class="required">Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="lecturer@university.edu"></asp:TextBox>
                            <div class="help-text">Your institutional email address</div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="txtPhone">Cell Phone</label>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="(555) 123-4567"></asp:TextBox>
                            <div class="help-text">Your primary contact number</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Employment Details Section -->
            <div class="form-section">
                <h3>Employment Details</h3>

                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="txtEmployeeNumber" class="required">Employee Number</label>
                            <asp:TextBox ID="txtEmployeeNumber" runat="server" CssClass="form-control" placeholder="EMP-2025-001234"></asp:TextBox>
                            <div class="help-text">Your unique employee identification number</div>
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="txtStartDate" class="required">Employment Start Date</label>
                            <asp:TextBox ID="txtStartDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            <div class="help-text">Date you started employment at the institution</div>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="ddlDepartment" class="required">Department</label>
                            <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Select Department" Value=""></asp:ListItem>
                                <asp:ListItem Text="Computer Science" Value="Computer Science"></asp:ListItem>
                                <asp:ListItem Text="Mathematics" Value="Mathematics"></asp:ListItem>
                                <asp:ListItem Text="Physics" Value="Physics"></asp:ListItem>
                                <asp:ListItem Text="Chemistry" Value="Chemistry"></asp:ListItem>
                                <asp:ListItem Text="Biology" Value="Biology"></asp:ListItem>
                                <asp:ListItem Text="Engineering" Value="Engineering"></asp:ListItem>
                                <asp:ListItem Text="Business" Value="Business"></asp:ListItem>
                                <asp:ListItem Text="Humanities" Value="Humanities"></asp:ListItem>
                            </asp:DropDownList>
                            <div class="help-text">Select your primary department</div>
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="ddlPosition" class="required">Position</label>
                            <asp:DropDownList ID="ddlPosition" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Select Position" Value=""></asp:ListItem>
                                <asp:ListItem Text="Lecturer" Value="Lecturer"></asp:ListItem>
                                <asp:ListItem Text="Senior Lecturer" Value="Senior Lecturer"></asp:ListItem>
                                <asp:ListItem Text="Associate Professor" Value="Associate Professor"></asp:ListItem>
                                <asp:ListItem Text="Professor" Value="Professor"></asp:ListItem>
                                <asp:ListItem Text="Visiting Professor" Value="Visiting Professor"></asp:ListItem>
                                <asp:ListItem Text="Adjunct Professor" Value="Adjunct Professor"></asp:ListItem>
                            </asp:DropDownList>
                            <div class="help-text">Your current academic position</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Additional Information Section -->
            <div class="form-section">
                <h3>Additional Information</h3>

                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="ddlQualification" class="required">Highest Qualification</label>
                            <asp:DropDownList ID="ddlQualification" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Select Qualification" Value=""></asp:ListItem>
                                <asp:ListItem Text="PhD" Value="PhD"></asp:ListItem>
                                <asp:ListItem Text="Master's Degree" Value="Master's Degree"></asp:ListItem>
                                <asp:ListItem Text="Bachelor's Degree" Value="Bachelor's Degree"></asp:ListItem>
                                <asp:ListItem Text="Professional Certification" Value="Professional Certification"></asp:ListItem>
                                <asp:ListItem Text="Other" Value="Other"></asp:ListItem>
                            </asp:DropDownList>
                            <div class="help-text">Select your highest academic qualification</div>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-12">
                        <div class="form-group">
                            <label for="txtSpecialization">Area of Specialization</label>
                            <asp:TextBox ID="txtSpecialization" runat="server" CssClass="form-control" 
                                        TextMode="MultiLine" Rows="4" 
                                        placeholder="Briefly describe your areas of expertise and specialization..."></asp:TextBox>
                            <div class="help-text">Your academic qualifications and area of expertise</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Action Buttons -->
            <div class="row mt-4">
                <div class="col-12 text-center">
                    <asp:Button ID="btnSaveDraft" runat="server" Text="Save Draft" CssClass="btn btn-secondary btn-portal me-2" OnClick="btnSaveDraft_Click" />
                    <asp:Button ID="btnBackToLogin" runat="server" Text="Back to Login" CssClass="btn btn-outline-secondary btn-portal me-2" OnClick="btnBackToLogin_Click" />
                    <asp:Button ID="btnSaveContinue" runat="server" Text="Save & Continue" CssClass="btn btn-primary btn-portal" OnClick="btnSaveContinue_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>