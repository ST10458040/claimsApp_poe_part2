<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="claimsApp.Login" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login - Contract Claim System</title>

    <!-- Bootstrap CSS -->
    <link href="~/Content/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />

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
            flex-direction: column;
            text-align: center;
        }

        h1 {
            font-weight: 700;
            color: #1b1b1b;
            margin-bottom: 10px;
        }

        p.subtitle {
            color: #6c757d;
            margin-bottom: 40px;
        }

        .roles-grid {
            display: flex;
            justify-content: center;
            gap: 25px;
            flex-wrap: wrap;
        }

        .role-card {
            background-color: white;
            border-radius: 15px;
            border: 1px solid transparent;
            box-shadow: 0 2px 6px rgba(0,0,0,0.05);
            width: 220px;
            height: 180px;
            padding: 30px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .role-card:hover, .role-card.active {
            border: 1.5px solid #0d6efd;
            transform: translateY(-4px);
            box-shadow: 0 4px 12px rgba(13,110,253,0.15);
        }

        .role-icon {
            font-size: 45px;
            color: #0d6efd;
            margin-bottom: 15px;
        }

        .role-title {
            font-size: 1.05rem;
            font-weight: 600;
            color: #1b1b1b;
        }

        @media (max-width: 768px) {
            .roles-grid {
                flex-direction: column;
                align-items: center;
            }
        }
    </style>
</head>

<body>
    <form runat="server">
        <div class="main-container">
            <h1>Contract Claim System</h1>
            <p class="subtitle">Select your role to continue</p>

            <div class="roles-grid">
                <!-- Lecturer -->
                <asp:LinkButton ID="btnLecturer" runat="server" CssClass="role-card" OnClick="btnLecturer_Click">
                    <div class="role-icon"><i class="bi bi-mortarboard"></i></div>
                    <div class="role-title">Lecturer</div>
                </asp:LinkButton>

                <!-- Program Coordinator -->
                <asp:LinkButton ID="btnCoordinator" runat="server" CssClass="role-card" OnClick="btnCoordinator_Click">
                    <div class="role-icon"><i class="bi bi-people"></i></div>
                    <div class="role-title">Program Coordinator</div>
                </asp:LinkButton>

                <!-- Program Manager -->
                <asp:LinkButton ID="btnManager" runat="server" CssClass="role-card" OnClick="btnManager_Click">
                    <div class="role-icon"><i class="bi bi-person-gear"></i></div>
                    <div class="role-title">Program Manager</div>
                </asp:LinkButton>

                <!-- Administrator -->
                <asp:LinkButton ID="btnAdmin" runat="server" CssClass="role-card" OnClick="btnAdmin_Click">
                    <div class="role-icon"><i class="bi bi-shield-check"></i></div>
                    <div class="role-title">Administrator</div>
                </asp:LinkButton>
            </div>
        </div>
    </form>

    <!-- Bootstrap JS -->
    <script src="~/Scripts/bootstrap.bundle.min.js"></script>
</body>
</html>
