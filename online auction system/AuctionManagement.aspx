<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AuctionManagement.aspx.cs" Inherits="Online_Auction_System.AuctionManagement" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css"">
body
{
    font-family:'Helvetica Neue', Arial,san-serif;
    margin:0;
    background-color:#eaeef1;
}
.winner-container 
{
    background:#ffffff;
    padding:20px;
    border-radius:8px;
    box-shadow:0px 4px 8px rgba(0,0,0,0.1);
    max-width:600px;
    margin:30px auto;
    text-algin:center;
    margin-bottom:12px;
    margin-right:314px;
}
h2 
{
    color:#265073;
    font-size:20px;
    margin-bottom:15px;
}
.dropdown 
{
    width:100%;
    padding:8px;
    border-radius:5px;
    border:1px solid #ccc;
    margin-bottm:15px;
}
.winner-label 
{
    font-weight:bold;
    font-size:18px;
}
.bid-label 
{
   font-weight:bold;
    font-size:18px;
}
.date-label 
{
     color:#6c757d;
    font-size:18px;
}
.table-bordered 
{
    margin-left:585px;
}
</style>
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="new">
           <div class="winner-container">
           <h2>Announce Auction Winner</h2>
               <asp:DropDownList ID="productdl" runat="server" AutoPostBack="true" 
                   CssClass="dropdown aspNetDropDown" 
                   onselectedindexchanged="productdl_SelectedIndexChanged" >
               </asp:DropDownList>
               <p><span class="winner-label">Highest Bidder:</span>
               <asp:Label ID="lblwinner" runat="server" Text="Label" ForeColor="#265073"></asp:Label></p>

          <p><span class="bid-label">Highest Bidder:</span>
              <asp:Label ID="lblbid" runat="server" Text="0" ForeColor="#265073"></asp:Label></p>
              <br />
               <asp:Button ID="Button1" runat="server" Text="Announce Winner Result" 
                   BackColor="#265073"  Font-Bold="True" ForeColor="White" 
                   onclick="Button1_Click"  />
       <h2>Anction Winners</h2>
               <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                   onselectedindexchanged="GridView1_SelectedIndexChanged" 
                   style="margin-left: 16px" Width="573px" CellPadding="4" 
                   ForeColor="#333333" GridLines="None">
                   <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                   <Columns>
                       <asp:BoundField DataField="WinnerID" HeaderText="ID" />
                         <asp:BoundField DataField="ProductName" HeaderText="ProductName" />
                           <asp:BoundField DataField="WinnerName" HeaderText="Winner" />
                 <asp:BoundField DataField="WinningBid" HeaderText="Winning Bid " 
                           DataFormatString="{0:N2}"  />
                 <asp:BoundField DataField="AnnouncementDate" HeaderText="Announced On "  />
               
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
           </div>

        </asp:Content>

