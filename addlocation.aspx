<%@ Page Title="" Language="C#" MasterPageFile="~/pump.Master" AutoEventWireup="true" CodeBehind="addlocation.aspx.cs" Inherits="cnglocator.addlocation" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="shadow-lg container" style="margin-top:5%; padding:50px">
<center> <h3>Upload Link</h3></center>
    <p>&nbsp;</p>
    <asp:Label ID="lbllink" runat="server" Text="Enter link"></asp:Label>
    <asp:TextBox ID="txtlink" runat="server" CssClass="form-control form-control-sm"></asp:TextBox>
     <div style="margin-top:10px; text-align:right">
    <asp:Button ID="btnadd" runat="server" Text="Add"  
             CssClass="btn btn-sm btn-outline-primary" onclick="btnadd_Click" />

    <asp:Button ID="btncancel" runat="server" Text="Cancel" CssClass="btn btn-sm btn-outline-primary" />

    </div>
    </div>

</asp:Content>
