<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="report.aspx.cs" Inherits="Online_Auction_System.report" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
.winner 
{
    background-color:#d4edda;
    color:#155724;
    font-weight:bold;
    border-left:5px solid #28a745;
}
.not-winner 
{
    background-color:#f8d7da;
    color:#721c24;
    position:relative;
    font-weight:bold;
   border-left:5px solid #dc3545;
}
   .not-winnner::after 
   {
   color:red;
   font-size:20px;
   font-weight:bold;
   position:absolute;
   top:50%;
   right:15px;
   transform:translateY(-50%);
   }
   .winner:hover 
   {
       box-shadow:0px 0px 10px rgba(40,147,69,0.7);
   }
  .not-winner:hover 
  {
      opacity:0.8;
  }
  .table 
  {
      margin-left:429px;
  }
  
</style>
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="new">

          <h2 style="text-align: center">Auction Reports</h2> 
          <br />
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" 
              AutoGenerateColumns="False" CssClass="table" Height="312px" Width="727px" 
              ondatabound="GridView1_DataBound" onrowdatabound="GridView1_RowDataBound" 
              onselectedindexchanged="GridView1_SelectedIndexChanged" 
    CellPadding="4" ForeColor="#333333" GridLines="None">
        <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
        <Columns>
            <asp:BoundField DataField="ProductName" HeaderText="Product Name" />
              <asp:BoundField DataField="BidderName" HeaderText="Bidder Name" />
          
             <asp:BoundField DataField="BidAmount" HeaderText="BidAmount" />
            <asp:BoundField DataField="BidTime" DataFormatString="{0: dd MMM yyyy HH:mm}" 
                HeaderText="BidTime" />
            
            <asp:TemplateField HeaderText="Status">
            <ItemTemplate>
                     <asp:Label ID="Label1" runat="server" Text='<%# Eval("Status") %> ' CssClass = '<%# Eval("Status").ToString() =="Winner" ? "winner-label" : "not-winner-label" %>'></asp:Label>
  </ItemTemplate>
            </asp:TemplateField>
            
        </Columns>
        <EditRowStyle BackColor="#999999" />
        <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
        <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
        <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
        <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
        <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
        <SortedAscendingCellStyle BackColor="#E9E7E2" />
        <SortedAscendingHeaderStyle BackColor="#506C8C" />
        <SortedDescendingCellStyle BackColor="#FFFDF8" />
        <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
    </asp:GridView>
          <br />
  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          <asp:SqlDataSource ID="SqlDataSource1" runat="server"></asp:SqlDataSource>
          <br />
        </asp:Content>

