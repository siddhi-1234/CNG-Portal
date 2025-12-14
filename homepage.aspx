<%@ Page Title="" Language="C#" MasterPageFile="~/main.Master" AutoEventWireup="true" CodeBehind="homepage.aspx.cs" Inherits="cnglocator.homepage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
<div id="carouselExampleInterval" class="carousel slide" data-bs-ride="carousel">
  <div class="carousel-inner">
    <div class="carousel-item active" data-bs-interval="1000">
      <img src="cng2.jpg" class="d-block w-100 h-30" style="height":"auto" alt="...">
    </div>
    <div class="carousel-item" data-bs-interval="2000">
      <img src="cng10.jpg" class="d-block w-100 h-30" style="height":"auto" alt="...">
    </div>
    <div class="carousel-item">
      <img src="cng9.png" class="d-block w-100 h-30" style="height":"auto" alt="...">
    </div>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleInterval" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleInterval" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>
</div>











<div class="container bg-light shadow-lg rounded-4" style="margin-top:5%; padding:50px">
      <center> <h3 class="animate-character">Search pump</h3></center>
    <asp:TextBox ID="txtsearch" runat="server" CssClass="form-control form-control-sm"></asp:TextBox>
     <div style="text-align:right; margin-top:20px;">
    <asp:Button ID="btnsearch" runat="server" Text="Search" CssClass="btn btn-sm btn-outline-success"
        onclick="btnsearch_Click" />
        </div>
        </div>

<div class="container" style="margin-top:5%">
<div class="row">

<asp:Repeater runat="server" ID="reppump" onitemcommand="reppump_ItemCommand">

<ItemTemplate>
    <div class="col-sm-3">
        
        <div class="shadow zoomeffect" style="padding:10px">
             <h3><%#Eval("pname")%></h3>
             <hr style="margin-left:20%;margin-right:20%"/>
             <%#Eval("address")%>, <%#Eval("city")%>, <%#Eval("State")%>
             <br/>
            CNG Availablity:-<b> <%#Eval("flag")%></b><br/>
           <a href=<%#Eval("link")%> target="_blank" class="btn btn-sm btn-success">Show On Map</a>
           <i class="fa-solid fa-gas-pump fa-lg" style="color: #2f9836;"></i>
        </div>

    </div>
</ItemTemplate>

</asp:Repeater>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL" crossorigin="anonymous"></script>
</head>
</asp:Content>
