<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="viewbids.aspx.cs" Inherits="Online_Auction_System.viewbids" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<style type= "text/css">
     .grid-container 
{
    
    display:flex;
    justify-content:center;
    min-height:90vh;
    margin-left:344px;
    max-width:900px;
    margin-top:5%;
     }
     .style1
    {
        text-align: center;
    }
     </style>





</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="home" runat="server">
<h1 class="style1">Bids Details</h1>
<div class="grid-container">
    <asp:GridView ID="gvBids" runat="server" AutoGenerateColumns="False" 
        CellPadding="4" ForeColor="#333333" GridLines="None" 
        onselectedindexchanged="gvBids_SelectedIndexChanged" 
        ondatabound="gvBids_DataBound" style="margin-left: 0px" >
        <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
        <Columns>
            <asp:BoundField DataField="BidId" HeaderText="Bid ID" />
            <asp:BoundField DataField="ProductName" HeaderText="Product" />
            <asp:BoundField DataField="FullName" HeaderText="Bidder" />
            <asp:BoundField DataField="BidAmount" HeaderText="Bid Amount" />
            <asp:BoundField DataField="BidTime" HeaderText="Bid Time" />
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
<asp:Content ID="Content4" runat="server" 
    contentplaceholderid="ContentPlaceHolder1">
       <div class="main" >
       <div class="logo-title" >
           <asp:ImageButton ID="ImageButton1" runat="server" Height="66px" 
               ImageUrl="~/uploads/1.jpeg" />
           <asp:Label ID="Label1" runat="server" Text="Online Auction System" Font-Bold="True" Font-Names="Comic Sans MS" ForeColor="White"></asp:Label>
    <br />
         
              <asp:Menu ID="Menu1" runat="server" Orientation="Horizontal" StaticSubMenuIndent="10px"
          ForeColor="White" DynamicHorizontalOffset="2" Font-Bold="true" 
               Font-Names="Comic Sans MS" Font-Size="Medium" 
               onmenuitemclick="Menu1_MenuItemClick1">
           <DynamicHoverStyle BackColor="#284E98" ForeColor="White" />
             <DynamicMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px" />
             <DynamicMenuStyle BackColor="#B5C7DE" />
             <DynamicSelectedStyle BackColor="#507CD1"/>
          
               <Items>
                 <asp:MenuItem Text="DashBoard" Value="DashBoard" NavigateUrl="~/Seller.aspx"></asp:MenuItem>
                 <asp:MenuItem Text="Add Category" Value="Add Category" 
                       NavigateUrl="~/categoryadd.aspx"></asp:MenuItem>
                 <asp:MenuItem Text="Add Product" Value="Add Product" 
                       NavigateUrl="~/productadd.aspx"></asp:MenuItem>
                 <asp:MenuItem NavigateUrl="~/viewproduct.aspx" Text="View Product" 
                       Value="View Product">
                 </asp:MenuItem>
                 <asp:MenuItem NavigateUrl="~/viewbids.aspx" Text="View Bids" Value="View Bids">
                 </asp:MenuItem>
                   <asp:MenuItem NavigateUrl="~/loginn.aspx" Text="Log out" Value="Log out">
                   </asp:MenuItem>
             </Items>
            
            <StaticHoverStyle BackColor="#333333" ForeColor="White"  BorderColor="#999999" />
            <StaticMenuItemStyle HorizontalPadding ="5px" VerticalPadding="2px" />
                  <StaticSelectedStyle BackColor="#070CD1" />
            </asp:Menu>
       </div>
     
         </div>
    </asp:Content>



