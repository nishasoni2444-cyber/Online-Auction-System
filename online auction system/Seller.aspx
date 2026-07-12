<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Seller.aspx.cs" Inherits="Online_Auction_System.Seller" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
.content 
{
    
    margin:20px;
    padding:20px;
    background-color:White;
    border-radius:10px;
    box-shadow:0 4px 8px rgba(0,0,0,0.1);
    font-family:Arial,sans-serif;
}
.content h2 
{   font-size:24px;
    color:#333;
    margin-bottom:10px;
    text-align:center;
}
.content p 
{
    font-size:16px;
    color:#666;
    margin-bottom:20px;
    text-align:center;
}

.dashboard-stats 
{
    display:flex;
    gap:10px;
    margin:20px 0;
    flex-wrap:wrap;
    justify-content:space-between;
}
.stat-card
{
    flex:1 1calc(25% -20px);
    max-width:270px;
    background-color:#f8f9fa;
    border:1px solid #ddd;
    border-radius:8px;
    padding:15px;
    text-align:center;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    transition:transform 0.3s, box-shadow 0.3s;
}
.stat-card:hover 
{
    transform:translateY(-5px);
    box-shadow:0 6px 10px rgba(0,0,0,0.15);
}
.stat-card h3 
{
    margin:0 0 10px;
    font-size:18px;
    color:#265073;
    font-weight:bold;
}
.stat-card p 
{
    margin:0;
    font-size:20px;
    color:#333;
    font-weight:bold;
     
  
}
.footer 
{
    background-color:#343a40;
    color:White;
    text-align:center;
    padding:10px;
    margin-top:30px;
    border-radius:8px;
    font-size:14px;
}
    

</style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="home" runat="server">

    <div class="content">
<h2>Welcome,Seller</h2>
<p>Here's an overview of your activity:</p>
<p> </p>
<div class="dashboard-stats">
<div class="stat-card">
<h3>Total Products</h3>
<p>
    <asp:Label ID="lblTotalproduct" runat="server" ></asp:Label></p>
    </div>

    <div class="stat-card">
<h3>Active Auctions</h3>
<p>
    <asp:Label ID="lblActiveproduct" runat="server"></asp:Label></p>
    </div>

    <div class="stat-card">
<h3>Total Bids</h3>
<p>
    <asp:Label ID="lblTotalBids" runat="server"></asp:Label></p>
    </div>

    <div class="stat-card">
<h3>Total Revenue</h3>
<p>
    <asp:Label ID="Label3" runat="server"></asp:Label></p>
    </div>
    </div>


    </div>
  
  </asp:Content>
<asp:Content ID="Content4" runat="server" 
    contentplaceholderid="ContentPlaceHolder1">
       <div class="main">
       <div class="logo-title">
           <asp:ImageButton ID="ImageButton1" runat="server" Height="66px" 
               ImageUrl="~/uploads/1.jpeg" />
           <asp:Label ID="Label1" runat="server" Text="Online Auction System" Font-Bold="True" Font-Names="Comic Sans MS" ForeColor="White"></asp:Label>
    <br />
         
              <asp:Menu ID="Menu1" runat="server" Orientation="Horizontal" StaticSubMenuIndent="10px"
          ForeColor="White" DynamicHorizontalOffset="2" Font-Bold="true" Font-Names="Comic Sans MS" Font-Size="Medium">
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
                 <asp:MenuItem  Text="View Bids" Value="View Bids" NavigateUrl="~/viewbids.aspx">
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

