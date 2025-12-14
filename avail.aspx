<%@ Page Title="" Language="C#" MasterPageFile="~/pump.Master" AutoEventWireup="true" CodeBehind="avail.aspx.cs" Inherits="cnglocator.avail" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <center>
        <h3>
            <asp:Label ID="lblstatus" runat="server" Font-Bold="True" Font-Size="26pt" 
                Text="Not yet set"></asp:Label>
        </h3>
<div class="container bg-light shadow-lg rounded-4" style="margin-top:5%; padding:50px">
<center> <h3>CNG Status</h3>
    <p>&nbsp;</p>
    <p>&nbsp;</p></center>
    <asp:Button ID="btnavail" runat="server" Text="Available" 
        CssClass="btn btn-sm btn-outline-success" onclick="btnavail_Click"/>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    <asp:Button ID="btnnotavil" runat="server" Text="Not Available" 
        CssClass="btn btn-sm btn-outline-success" onclick="btnnotavil_Click" />

</div>
</center>
</asp:Content>
