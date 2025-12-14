<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="pump_list.aspx.cs" Inherits="cnglocator.pump_list" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="container bg-light shadow-lg rounded-4" style="margin-top:5%; padding:50px">
      <center> <h3>Pump List</h3></center>

    <asp:TextBox ID="txtadminpump" placeholder="Area Name/City/Pump Name" CssClass="form-control form-control-sm" runat="server"></asp:TextBox>

          <div style="text-align:right; margin-top:20px;">
    <asp:Button ID="btnshow" runat="server" Text="Show Pump" 
                  CssClass="btn btn-sm btn-outline-success" onclick="btnshow_Click" />


</div>


<center>
    <asp:GridView AutoGenerateColumns="false" ID="gvpumplist" runat="server" CellPadding="4" ForeColor="#333333" 
              GridLines="None">
              <Columns>
                <asp:BoundField DataField="pname" HeaderText="Pump Name" />
                <asp:BoundField DataField="address" HeaderText="Address" />
                <asp:BoundField DataField="state" HeaderText="State" />
                <asp:BoundField DataField="city" HeaderText="City" />
                <asp:BoundField DataField="mobileno" HeaderText="Contact Number" />
              </Columns>



        <AlternatingRowStyle BackColor="White" />
        <EditRowStyle BackColor="#2461BF" />
        <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
        <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
        <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
        <RowStyle BackColor="#EFF3FB" />
        <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
        <SortedAscendingCellStyle BackColor="#F5F7FB" />
        <SortedAscendingHeaderStyle BackColor="#6D95E1" />
        <SortedDescendingCellStyle BackColor="#E9EBEF" />
        <SortedDescendingHeaderStyle BackColor="#4870BE" />
    </asp:GridView>
    </center>
</div>
</asp:Content>
