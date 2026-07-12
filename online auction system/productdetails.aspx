<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="productdetails.aspx.cs" Inherits="Online_Auction_System.productdetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
   .product-details-container
  {
    display:flex;
    align-items:flex-start;
    gap:30px;
    margin:20px;
    font-family:Arial, Sans-Serif;    
  }  
  .product-image
  {
    flex:1;
    max-width:300px;
    margin-top:20px;    
  }
  .product-image img
  {
    border-radius:10px;
    box-shadow:0 4px 8px rgba(0,0,0,0.1);
    width:100;
    height:auto;    
  }
  .product-info
  {
    flex:2;
    display:flex;
    flex-direction:column;    
  }
  .product-info h2
  {
    font-size:24px;
    color:#007bff;
    margin-bottom:15px;
    border-bottom:2px solid #007BFF;
    padding-bottom: 5px;  
  }
  .product-info p
  {
      font-size:16px;
      margin:10px 0;
      line-height:1.6;
  }
  .product info strong
  {
      color:#444;
      font-weight:bold;
  }    
    
  @media (max-width:768px)
  {
   .product-details-container
   {
       flex-direction:column;
       align-items:center;
       text-align:center;  
  }  
  .product-image
  {
    max-width:100%;    
  }   
  
  .product-info
  {
     align-items:center; 
  }
   .style1 h2
   {
      font-size:24px;
      color:#007bff;
      text-align:left;
      border-bottom: 2px solid #007bff;
      padding-bottom:5px;
      margin-bottom:20px; 
   }
   
   .style1 p
   {
       font-size:16px;
       margin:10px 0;
       line-height:1.6;
   }
   .style1 strong
   {
       color:#444;
   }
   
   .overlay
   {
       display:none;
       position:fixed;
       top:0;
       left:0;
       width:100%;
       height:100%;
       background: rgba(0,0,0,0.7);
       z-index:1000;
       justify-content:center;
       align-items:center;
   }
   
   
    
   
</style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="home" runat="server">
    <div class="product-details-container">
<div class="product-image">
    <asp:ImageButton ID="img" runat="server"  alt="ProductImage" Width="300" 
        Height="350" onclick="img_Click"/></div>
    <div class="product-info">
    <h2>Product Details</h2>
    <p><strong>Category:</strong><asp:Label ID="lblCategory" runat="server" Text="Label"></asp:Label></p>
     <p><strong>Product Name:</strong><asp:Label ID="ProductName" runat="server" Text="Label"></asp:Label></p>
     <p><strong>Description:</strong><asp:Label ID="lblDescription" runat="server" Text="Label"></asp:Label></p>
     <p><strong>Starting Price:</strong><asp:Label ID="lblStartingPrice" runat="server" Text="Label"></asp:Label></p>
      <p><strong>Auction Ends:</strong><asp:Label ID="lblAuctionEndTime" runat="server" Text="Label"></asp:Label></p>
       <p><strong>Current Highest Bid:</strong><asp:Label ID="lblCurrentHighestBid" runat="server" Text="Label"></asp:Label></p><br />
       <asp:TextBox ID="name" runat="server" placeholder="Enter Your Fullname" Width ="395px"></asp:TextBox><br />
        <asp:TextBox ID="txtamount" runat="server" placeholder="Enter Your Bid" Width ="395px"></asp:TextBox>
        <asp:Button ID="Button1"
            runat="server" Text="Place Bid" Width="110px" BackColor="#265073" 
            Font-Bold="True"  Height="32px" ForeColor="White" onclick="Button1_Click"/>

            </div>
            </div>
          
</asp:Content>
<asp:Content ID="Content4" runat="server" 
    contentplaceholderid="ContentPlaceHolder1">
       <div class="main" >
       <div class="logo-title" >
           <asp:ImageButton ID="ImageButton1" runat="server" Height="66px" 
               ImageUrl="~/uploads/1.jpeg" />
           <asp:Label ID="Label1" runat="server" Text="Online Auction System" Font-Bold="True" Font-Names="Comic Sans MS" ForeColor="White"></asp:Label>
           <asp:TextBox ID="TextBox1" runat="server" TextMode="Search" placeholder="Search for Products.." Height="42px" Width="440px"></asp:TextBox>
         <asp:ImageButton ID="ImageButton2" runat="server" Height="39px" 
               ImageUrl="~/uploads/s.jpeg" />
    <br />
         
              <asp:Menu ID="Menu1" runat="server" Orientation="Horizontal" StaticSubMenuIndent="10px"
          ForeColor="White" DynamicHorizontalOffset="2" Font-Bold="true" Font-Names="Comic Sans MS" Font-Size="Medium">
           <DynamicHoverStyle BackColor="#284E98" ForeColor="White" />
             <DynamicMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px" />
             <DynamicMenuStyle BackColor="#B5C7DE" />
             <DynamicSelectedStyle BackColor="#507CD1"/>
          
               <Items>
                 <asp:MenuItem Text="Home" Value="Home" NavigateUrl="~/home.aspx"></asp:MenuItem>
                 <asp:MenuItem Text="Place Bid" Value="Place Bid" 
                       NavigateUrl="~/productdetails.aspx"></asp:MenuItem>
                 <asp:MenuItem Text="Winning Product" Value="Winning Product" 
                       NavigateUrl="~/WinningProduct.aspx"></asp:MenuItem>
                 <asp:MenuItem NavigateUrl="~/Contactus.aspx" Text="Contact us" Value="Contact us">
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

