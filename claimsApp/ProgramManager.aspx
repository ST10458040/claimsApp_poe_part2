<%@ Page Title="Program Manager" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProgramManager.aspx.cs" Inherits="claimsApp.ProgramManager" %>

<asp:Content ID="ContentHeader" ContentPlaceHolderID="ContentHeader" runat="server">
    <div class="content-header">
        <h2>Program Manager</h2>
        <p class="lead">Administrative program management</p>
    </div>
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item"><a runat="server" href="~/">Home</a></li>
    <li class="breadcrumb-item active">Program Manager</li>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="alert alert-warning">
        <h4>Program Manager Dashboard</h4>
        <p>This section is for administrative users only.</p>
        <p>Feature coming soon...</p>
    </div>
</asp:Content>