<%@ Page Title="" Language="C#" MasterPageFile="~/pump.Master" AutoEventWireup="true" CodeBehind="pumpprofile.aspx.cs" Inherits="cnglocator.pumpprofile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="shadow-lg container" style="margin-top:5%; padding:50px">
<center> <h3>Upload Documents</h3></center>
    <p>&nbsp;</p>
    <asp:Label ID="lbladhar" runat="server" Text="Owner Adhar"></asp:Label>
    <asp:FileUpload ID="Fuadhar" runat="server" CssClass="form-control form-control-sm " />
    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
        ControlToValidate="Fuadhar" ErrorMessage="Upload Aadhar" ForeColor="Red"></asp:RequiredFieldValidator>
    <asp:Label ID="lbllicense" runat="server" Text="Pump Licenses"></asp:Label>
    <asp:FileUpload ID="Fulicense" runat="server" CssClass="form-control form-control-sm"/>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
        ControlToValidate="Fulicense" ErrorMessage="Upload license" ForeColor="Red"></asp:RequiredFieldValidator>
    <div style="margin-top:10px; text-align:right">
    <asp:Button ID="Btnupload" runat="server" Text="Upload Documents" 
            CssClass="btn btn-sm btn-outline-primary" onclick="Btnupload_Click" />
    <asp:Button ID="Btncancel" runat="server" Text="Cancel" CssClass="btn btn-sm btn-outline-primary"/>
    
    </div>
</div>

</asp:Content>
