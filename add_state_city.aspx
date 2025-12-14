<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="add_state_city.aspx.cs" Inherits="cnglocator.add_state_city" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">



<div class="shadow-lg container" style="margin-top:5%; padding:50px">
    <h3>Add State</h3>
    <asp:TextBox ID="txtstate" CssClass="form-control" placeholder="Enter State" 
        runat="server" ValidationGroup="state"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
        ErrorMessage="Enter State" ControlToValidate="txtstate" ForeColor="Red" 
        ValidationGroup="state"></asp:RequiredFieldValidator>


    <div style="margin-top:20px; text-align:right">
        <asp:Button ID="btnaddstate" runat="server" Text="Add State" 
            CssClass="btn btn-sm btn-outline-primary" onclick="btnaddstate_Click" 
            ValidationGroup="state" />
    </div>


    <div style="margin-top:20px;">
                <center>
                <asp:GridView runat="server" ID="gvstate" AutoGenerateColumns="False" 
                    BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" 
                    CellPadding="3" onrowcommand="gvstate_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="statename" HeaderText="State" />

                    </Columns>
                    <Columns>
                        <asp:TemplateField>
                            <ItemTemplate>
                                <asp:LinkButton CommandArgument=<%#Eval("stateid")%> CausesValidation="false" runat="server" ID="lbtndel" Text="Delete" style="text-decoration:none"></asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <FooterStyle BackColor="White" ForeColor="#000066" />
                    <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                    <RowStyle ForeColor="#000066" />
                    <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#F1F1F1" />
                    <SortedAscendingHeaderStyle BackColor="#007DBB" />
                    <SortedDescendingCellStyle BackColor="#CAC9C9" />
                    <SortedDescendingHeaderStyle BackColor="#00547E" />

                </asp:GridView>
                </center>
    </div>


</div>








<div class="shadow-lg container" style="margin-top:5%; padding:50px">
<h3>Add City</h3>
<asp:DropDownList runat="server" ID="drdstate" 
        CssClass="form-select form-select-sm" ValidationGroup="city">
<asp:ListItem Enabled=false>Select State</asp:ListItem>
</asp:DropDownList>


<br/>

<asp:TextBox runat="server" ID="txtcity" CssClass="form-control form-control-sm" 
        placeholder="Enter City" ValidationGroup="city"></asp:TextBox>

         <div style="margin-top:20px; text-align:right">
        <asp:Button ID="btnaddcity" runat="server" Text="Add city" 
            CssClass="btn btn-sm btn-outline-primary"  
            ValidationGroup="city" onclick="btnaddcity_Click" />
    </div>



    <div style="margin-top:20px; text-align:right">
         <center>
                <asp:GridView runat="server" ID="gvcity" AutoGenerateColumns="False" 
                    BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" 
                    CellPadding="3" onrowcommand="gvcity_RowCommand">
                
                <Columns>

                        <asp:BoundField DataField="statename" HeaderText="state" />

                    </Columns>
                
                
                
                
                    <Columns>

                        <asp:BoundField DataField="cityname" HeaderText="city" />

                    </Columns>
                    <Columns>
                        <asp:TemplateField>
                            <ItemTemplate>
                                <asp:LinkButton CommandArgument=<%#Eval("cityid")%> CausesValidation="false" runat="server" ID="cbtndel" Text="Delete" style="text-decoration:none"></asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
    
            <FooterStyle BackColor="White" ForeColor="#000066" />
                    <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                    <RowStyle ForeColor="#000066" />
                    <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#F1F1F1" />
                    <SortedAscendingHeaderStyle BackColor="#007DBB" />
                    <SortedDescendingCellStyle BackColor="#CAC9C9" />
                    <SortedDescendingHeaderStyle BackColor="#00547E" />

                </asp:GridView>
                </center>
    
    </div>
</div>



</asp:Content>
