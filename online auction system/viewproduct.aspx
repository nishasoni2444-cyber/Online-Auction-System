<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="viewproduct.aspx.cs" Inherits="Online_Auction_System.viewproduct" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="home" runat="server">

<br /><br />
<h2>&nbsp; Search and Manage Product</h2>&nbsp;&nbsp;
    <asp:TextBox ID="txtSearch" runat="server" placeholder="Enter Product ID" Height="32px" Width="181px"></asp:TextBox> &nbsp;&nbsp;
    <asp:Button ID="btnsearch" runat="server" Text="Search" Height="32px" 
        Width="107px" onclick="btnsearch_Click" />
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
        Height="158px" Width="1356px" CellPadding="4" ForeColor="#333333" 
        GridLines="None">
        <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
        <Columns>
            <asp:BoundField DataField="ProductID" HeaderText="ProductID" 
                SortExpression="ProductID" />
            <asp:BoundField DataField="ProductName" HeaderText="ProductName" 
                SortExpression="ProductName" />
                 <asp:BoundField DataField="CategoryID" HeaderText="CategoryID" 
                SortExpression="CategoryID" />
                  <asp:BoundField DataField="CategoryType" HeaderText="CategoryType" 
                SortExpression="CategoryType" />
           
                  <asp:BoundField DataField="Description" HeaderText="Description" 
                SortExpression="Description" />
            <asp:BoundField DataField="ProductImage" HeaderText="ProductImage" 
                SortExpression="ProductImage" />
                  <asp:BoundField DataField="AuctionStartTime" HeaderText="AuctionStartTime" 
                SortExpression="AuctionStartTime" />
            <asp:BoundField DataField="AuctionEndTime" HeaderText="AuctionEndTime" 
                SortExpression="StartingTime" />
                  <asp:BoundField DataField="StartingPrice" HeaderText="StartingPrice"
                SortExpression="StartingPrice" />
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










</asp:Content>
<asp:Content ID="Content4" runat="server" 
    contentplaceholderid="ContentPlaceHolder1">
       <div class="main" >
       <div class="logo-title" >
           <asp:ImageButton ID="ImageButton1" runat="server" Height="66px" 
               ImageUrl="~/uploads/1.jpeg" />
           <asp:Label ID="Label1" runat="server" Text="Online Auction System" Font-Bold="True" Font-Names="Comic Sans MS" ForeColor="White"></asp:Label>
         
              <asp:Menu ID="Menu1" runat="server" Orientation="Horizontal" StaticSubMenuIndent="10px"
          ForeColor="White" DynamicHorizontalOffset="2" Font-Bold="true" 
               Font-Names="Comic Sans MS" Font-Size="Medium" 
               onmenuitemclick="Menu1_MenuItemClick">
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

