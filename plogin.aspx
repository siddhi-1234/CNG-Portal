<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="plogin.aspx.cs" Inherits="cnglocator.plogin" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
<link href="maincss.css" rel="Stylesheet" type="text/css" />


    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div class="container bg-light shadow-lg rounded-4" style="margin-top:5%; padding:50px">
      <center> <h3>Pump Login</h3></center>
    <p>&nbsp;</p>


    <asp:TextBox ID="txtmobile" runat="server" placeholder="Enter Mobile Number" CssClass="form-control form-control-sm"></asp:TextBox>
    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
        ControlToValidate="txtmobile" ErrorMessage="Enter valid mobile number" 
        ForeColor="Red" ValidationExpression="^[0-9]{10}"></asp:RegularExpressionValidator>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
        ErrorMessage="Enter Mobile Number" ControlToValidate="txtmobile" 
        ForeColor="Red"></asp:RequiredFieldValidator>
<asp:TextBox ID="txtpassword" TextMode="Password" runat="server" placeholder="Enter Password" CssClass="form-control form-control-sm"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
        ErrorMessage="Enter Password" ControlToValidate="txtpassword" ForeColor="Red"></asp:RequiredFieldValidator>
<div style="text-align:right; margin-top:20px;">

<asp:Button runat="server" ID="btnlogin" Text="Login" 
        CssClass="btn btn-sm btn-outline-success" onclick="btnlogin_Click" />
<asp:Button runat="server" ID="btnregister" Text="Register" 
        CssClass="btn btn-sm btn-outline-primary" onclick="btnregister_Click" />
</div>


</div>
    </form>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL" crossorigin="anonymous"></script>
</body>
</html>
