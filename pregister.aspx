<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="pregister.aspx.cs" Inherits="cnglocator.pregister" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">


</head>
<body>
    <form id="form1" runat="server">
    
    


<div class="shadow-lg container" style="margin-top:5%; padding:50px">

   <center> <h3>Pump Registration</h3></center>
    <p>&nbsp;</p>



    <asp:TextBox ID="Txtpumpname" runat="server" placeholder="Enter pump name" CssClass="form-control form-control-sm"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
        ErrorMessage="Enter Pump name" ControlToValidate="Txtpumpname" ForeColor="Red"></asp:RequiredFieldValidator>

    
   
    <asp:TextBox ID="Txtaddress" runat="server" placeholder="Enter address" 
        CssClass="form-control form-control-sm" TextMode="MultiLine"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
        ErrorMessage="Enter Address" ControlToValidate="Txtaddress" ForeColor="Red"></asp:RequiredFieldValidator>
<br/>    
  Select State&nbsp; <asp:DropDownList ID="Drdstate" runat="server" 
        CssClass="form-select form-select-sm" AutoPostBack="True" 
        onselectedindexchanged="Drdstate_SelectedIndexChanged">
    </asp:DropDownList>
    
Select City
    <asp:DropDownList
        ID="Drdcity" runat="server" CssClass="form-select form-select-sm" 
        onselectedindexchanged="Drdcity_SelectedIndexChanged">
    </asp:DropDownList>
    
    <br />
    
    <asp:TextBox ID="Txtemail" runat="server" placeholder="Enter email id" CssClass="form-control form-control-sm"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
        ErrorMessage="Enter email id" ControlToValidate="Txtemail" ForeColor="Red"></asp:RequiredFieldValidator>
    
&nbsp; 
    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
        ErrorMessage="Enter valid email id" ControlToValidate="Txtemail" 
        ForeColor="Red" 
        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
    
   
    <asp:TextBox ID="Txtmobileno" runat="server" placeholder="Enter mobile number" 
        CssClass="form-control form-control-sm" MaxLength="10"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
        ErrorMessage="Enter Mobile Number" ControlToValidate="Txtmobileno" 
        ForeColor="Red"></asp:RequiredFieldValidator>
    
&nbsp;
    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" 
        ControlToValidate="Txtmobileno" ErrorMessage="Enter valid mobile number" 
        ForeColor="Red" ValidationExpression="^[0-9]{10}"></asp:RegularExpressionValidator>
     <asp:TextBox ID="Txtpassword" TextMode="Password" runat="server" placeholder="Enter password" CssClass="form-control form-control-sm"></asp:TextBox>

    
    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
        ControlToValidate="Txtpassword" ErrorMessage="Enter Password" ForeColor="Red"></asp:RequiredFieldValidator>
 
 <div style="margin-top:10px; text-align:right">
     <asp:Button ID="Btnregister" runat="server" Text="Register" 
        CssClass="btn btn-sm btn-outline-primary" onclick="Btnregister_Click"/>
   </div>
</div>
 

   
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL" crossorigin="anonymous"></script>

</body>
</html>
