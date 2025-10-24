<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="claimsApp.Default" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Contract Claim System</title>

    <!-- Bootstrap CSS -->
    <link href="~/Content/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background-color: #f8f9fc;
            font-family: 'Segoe UI', sans-serif;
        }

        .main-container {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            text-align: center;
            flex-direction: column;
        }

        .icon-circle {
            background-color: #e7f0ff;
            border-radius: 50%;
            padding: 30px;
            display: inline-flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 30px;
        }

        .icon-circle img {
            width: 80px;
            height: 80px;
            filter: brightness(0) saturate(100%) invert(30%) sepia(99%) saturate(5000%) hue-rotate(210deg) brightness(97%) contrast(104%);
        }

        h1 {
            font-weight: 700;
            font-size: 2.5rem;
            color: #1b1b1b;
        }

        p.subtitle {
            font-size: 1.25rem;
            color: #6c757d;
            margin-bottom: 5px;
        }

        p.description {
            color: #6c757d;
            margin-bottom: 30px;
        }

        .btn-primary {
            background-color: #0d6efd;
            border: none;
            padding: 10px 30px;
            font-size: 1.1rem;
            border-radius: 10px;
        }

        .btn-outline-primary {
            padding: 10px 30px;
            font-size: 1.1rem;
            border-radius: 10px;
        }

        .button-group {
            display: flex;
            justify-content: center;
            gap: 15px;
        }
    </style>
</head>

<body>
    <form runat="server">
        <div class="main-container">
            <div class="icon-circle">
                <img src="~/images/graduation-cap-icon.png" alt="Graduation Cap Icon" />
            </div>

            <h1>Contract Claim System</h1>
            <p class="subtitle">Streamlined claims management for academic institutions</p>
            <p class="description">Submit, review, and approve lecturer claims efficiently</p>

            <div class="button-group">
                <asp:Button ID="btnGetStarted" runat="server" Text="Get Started"
                    CssClass="btn btn-primary" OnClick="btnGetStarted_Click" />
                <asp:Button ID="btnSignIn" runat="server" Text="Sign In"
                    CssClass="btn btn-outline-primary" OnClick="btnSignIn_Click" />
            </div>
        </div>
    </form>

    <!-- Bootstrap JS -->
    <script src="~/Scripts/bootstrap.bundle.min.js"></script>
</body>
</html>
