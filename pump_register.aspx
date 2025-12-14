<%@ Page Title="" Language="C#" MasterPageFile="~/pump.Master" AutoEventWireup="true" CodeBehind="pump_register.aspx.cs" Inherits="cnglocator.pump_register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">





<div class="shadow-lg container" style="margin-top:5%; padding:50px">

   <center> <h3>Pump Registration</h3></center>
    <p>&nbsp;</p>



    <asp:TextBox ID="Txtpumpname" runat="server" placeholder="Enter pump name" CssClass="form-control form-control-sm"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
        ErrorMessage="Enter Pump name" ControlToValidate="Txtpumpname" ForeColor="Red"></asp:RequiredFieldValidator>

    
    <br />
    <br />
    <asp:TextBox ID="Txtaddress" runat="server" placeholder="Enter address" 
        CssClass="form-control form-control-sm" TextMode="MultiLine"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
        ErrorMessage="Enter Address" ControlToValidate="Txtaddress" ForeColor="Red"></asp:RequiredFieldValidator>
    
    <br />
    <br />
   &nbsp;Select State&nbsp; <asp:DropDownList ID="Drdstate" runat="server" 
        CssClass="form-select form-select-sm" AutoPostBack="True" 
        onselectedindexchanged="Drdstate_SelectedIndexChanged">
    </asp:DropDownList>
    
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Select City
    <asp:DropDownList
        ID="Drdcity" runat="server" CssClass="form-select form-select-sm">
    </asp:DropDownList>
    
    <br />
    <br />
    <asp:TextBox ID="Txtemail" runat="server" placeholder="Enter email id" CssClass="form-control form-control-sm"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
        ErrorMessage="Enter email id" ControlToValidate="Txtemail" ForeColor="Red"></asp:RequiredFieldValidator>
    
&nbsp; 
    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
        ErrorMessage="Enter valid email id" ControlToValidate="Txtemail" 
        ForeColor="Red" 
        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
    
    <br />
    <br />
    <asp:TextBox ID="Txtmobileno" runat="server" placeholder="Enter mobile number" CssClass="form-control form-control-sm"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
        ErrorMessage="Enter Mobile Number" ControlToValidate="Txtmobileno" 
        ForeColor="Red"></asp:RequiredFieldValidator>
    
&nbsp;
    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" 
        ControlToValidate="Txtmobileno" ErrorMessage="Enter valid mobile number" 
        ForeColor="Red" ValidationExpression="^[0-9]{10}"></asp:RegularExpressionValidator>
    <br />
    <br />
    <asp:TextBox ID="Txtpassword" TextMode="Password" runat="server" placeholder="Enter password" CssClass="form-control form-control-sm"></asp:TextBox>

    
    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
        ControlToValidate="Txtpassword" ErrorMessage="Enter Password" ForeColor="Red"></asp:RequiredFieldValidator>
    <br />
    <br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    <asp:Button ID="Btnregister" runat="server" Text="Register" 
        CssClass="btn btn-sm btn-outline-primary" onclick="Btnregister_Click"/>
   
</div>
 

</asp:Content>
