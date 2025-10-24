<%@ Page Title="My Claims" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyClaims.aspx.cs" Inherits="claimsApp.MyClaims" %>

<asp:Content ID="ContentHeader" ContentPlaceHolderID="ContentHeader" runat="server">
    <div class="content-header">
        <h2>My Claims</h2>
        <p class="lead">View and manage your submitted claims</p>
    </div>
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item"><a runat="server" href="~/">Home</a></li>
    <li class="breadcrumb-item active">My Claims</li>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="alert alert-info">
        <h4>My Claims Page</h4>
        <p>This page will display your submitted claims and their status.</p>
        <p>Feature coming soon...</p>
    </div>
</asp:Content>