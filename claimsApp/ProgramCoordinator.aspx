<%@ Page Title="Program Coordinator" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProgramCoordinator.aspx.cs" Inherits="claimsApp.ProgramCoordinator" %>

<asp:Content ID="ContentHeader" ContentPlaceHolderID="ContentHeader" runat="server">
    <div class="content-header">
        <h2>Program Coordinator</h2>
        <p class="lead">Program coordination and management</p>
    </div>
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item"><a runat="server" href="~/">Home</a></li>
    <li class="breadcrumb-item active">Program Coordinator</li>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="alert alert-warning">
        <h4>Program Coordinator Dashboard</h4>
        <p>This section is for program coordination functions.</p>
        <p>Feature coming soon...</p>
    </div>
</asp:Content>