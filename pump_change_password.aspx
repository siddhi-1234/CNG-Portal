<%@ Page Title="" Language="C#" MasterPageFile="~/pump.Master" AutoEventWireup="true" CodeBehind="pump_change_password.aspx.cs" Inherits="cnglocator.pump_change_password" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container bg-light shadow-lg rounded-4" style="margin-top:5%; padding:50px">


<asp:TextBox ID="txtpumpoldpass" runat="server" placeholder="Enter old Password" CssClass="form-control form-control-sm"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
        ErrorMessage="Enter old password" ControlToValidate="txtpumpoldpass" 
        ForeColor="Red"></asp:RequiredFieldValidator>
<asp:TextBox ID="txtpumpnewpass" TextMode="Password" runat="server" placeholder="Enter new Password" CssClass="form-control form-control-sm"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
        ErrorMessage="Enter new Password" ControlToValidate="txtpumpnewpass" ForeColor="Red"></asp:RequiredFieldValidator>
        <asp:TextBox ID="Txtpumpconfirmpass"  TextMode="Password" runat="server" placeholder="Enter confirm Password" CssClass="form-control form-control-sm"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
        ErrorMessage="Enter confirm password" ControlToValidate="Txtpumpconfirmpass" ForeColor="Red"></asp:RequiredFieldValidator>
        <asp:CompareValidator ID="CompareValidator1" runat="server" 
        ControlToCompare="txtpumpnewpass" ControlToValidate="Txtpumpconfirmpass" 
        ErrorMessage="Enter correct password" ForeColor="Red"></asp:CompareValidator>
    <br />
&nbsp;<div style="text-align:right; margin-top:20px;">

<asp:Button runat="server" ID="btnpumpchangepass" Text="Change Password" 
            CssClass="btn btn-sm btn-outline-success" onclick="btnpumpchangepass_Click" />
<asp:Button runat="server" ID="btnpumpclear" Text="Clear" CssClass="btn btn-sm btn-outline-success" />
</div>
</asp:Content>
