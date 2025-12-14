<%@ Page Title="" Language="C#" MasterPageFile="~/main.Master" AutoEventWireup="true" CodeBehind="admin_login.aspx.cs" Inherits="cnglocator.admin_login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="container bg-light shadow-lg rounded-4" style="margin-top:5%; padding:50px">
<center> <h3>Admin Login</h3></center>

<asp:TextBox ID="txtmobile" runat="server" placeholder="Enter Username" CssClass="form-control form-control-sm"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
        ErrorMessage="Enter Mobile Number" ControlToValidate="txtmobile" 
        ForeColor="Red"></asp:RequiredFieldValidator>
<asp:TextBox ID="txtpassword" TextMode="Password" runat="server" placeholder="Enter Password" CssClass="form-control form-control-sm"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
        ErrorMessage="Enter Password" ControlToValidate="txtpassword" ForeColor="Red"></asp:RequiredFieldValidator>
<div style="text-align:right; margin-top:20px;">

<asp:Button runat="server" ID="btnlogin" Text="Login" 
        CssClass="btn btn-sm btn-outline-success" onclick="btnlogin_Click" />

</div>
</div>
</asp:Content>
