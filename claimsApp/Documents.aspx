<%@ Page Title="Documents" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Documents.aspx.cs" Inherits="claimsApp.Documents" %>

<asp:Content ID="ContentHeader" ContentPlaceHolderID="ContentHeader" runat="server">
    <div class="content-header">
        <h2>Documents</h2>
        <p class="lead">Manage your documents and uploads</p>
    </div>
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item"><a runat="server" href="~/">Home</a></li>
    <li class="breadcrumb-item active">Documents</li>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="alert alert-info">
        <h4>Documents Page</h4>
        <p>This page will allow you to manage and upload supporting documents.</p>
        <p>Feature coming soon...</p>
    </div>
</asp:Content>