<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="home.aspx.cs" Inherits="Online_Auction_System.home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
       .product-container 
       {
           display:flex;
           flex-wrap:wrap;
           gap:20px;
           justify-content:flex-start;
           margin-top:20px;
       }
       .product-card 
       {
           width:300px;
           border:1px solid #ddd;
           border-radius:10px;
           background-color:#fff;
           overflow:hidden;
           box-shadow: 0 4px 8px rgba(0,0,0,0.1);
           transition:transform 0.3s.box-shadow 0.3s;
           position:relative;
       }
       .product-card:hover
       {
           transform:translateY(-5px);
           box-shadow:0 6px 12px rgba(0,0,0,0.2);
       }
       .product-image 
       {
          display: flex;
          position:relative;
          height:180px;
          background-color:#f5f5f5;
          display:flex;
          align-items:center;
          justify-content:center;
          
       }
       .product-image img 
       {
         max-width:100%;
         max-height:100%;
         object-fit:cover;
         
       }
       .featured-badge 
       {
           display:flex;
           position:absolute;
           top:10px;
           left:10px;
           background-color:#ffd700;
           color:#000;
           font-weight:bolod;
           padding:5px 10px;
           font-size:12px;
           border-radius:5px;
       }
       .product-info 
       {
           padding:15px;
       }
       .product-price 
       {
           font-size:20px;
           font-wight:bold;
           color:#2c3e50;
           margin:0;
       }
       .product-name
       {
           font-size:16px;
           color:#444;
           margin:10px 0;
       }
       .product-location,
       .product-date 
       {
          font-size:14px;
          color:#888;
       }
       .main 
       {
           background-color:#265073;
       }
       body 
       {
           font-family:'Helvetica Neue',Arial,sans-serig;
           margin:0;
           background-color:#eaeef1;
       }
        .product-item 
        {
            display:inline-block;
            margin:15px;
            padding:10px;
            border:1px solid #ddd;
            border-radius:8px;
            background-color:#f9f9f9;
            box-shadow:0 4px 6px rgba(0,0,0,0.1);
            text-align:center;
            width:220px;
            transition:transform 0.3s ease,box-shadow 0.3s ease;
        }
        .product-item:hover 
        {
            transform:translateY(-5px);
            box-shadow:0 8px 12px rgba(0,0,0,0.2);
        }
        .product-item img
        {
            width:100%;
            height:auto;
            border-radius:5px;
            
            
</style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="home" runat="server">
    <p>
<h2 style="font-weight:bold">
&nbsp;Category:</h2>
<p style="color:#000000; font-variant:small-caps; font-family: 'Comic Sans MS';">
&nbsp;&nbsp
&nbsp;&nbsp
&nbsp;&nbsp; Users Browse through These Auctions,View Product Details, And Place Bids.</p></p>
    <asp:ImageButton ID="art_btn" runat="server" Height="187px" 
        CommandArgument="Art" Width="203px" onclick="art_btn_Click" 
    ImageUrl="~/uploads/art.jpeg" />
    &nbsp;&nbsp
&nbsp;&nbsp
&nbsp;&nbsp;
&nbsp;&nbsp
&nbsp;&nbsp;
    <asp:ImageButton ID="fur_btn" runat="server" Height="187px" 
        CommandArgument="Furniture" Width="203px" onclick="fur_btn_Click" 
    ImageUrl="~/uploads/furniture.jpeg" />
    &nbsp;&nbsp
&nbsp;&nbsp
&nbsp;&nbsp;
&nbsp;&nbsp
&nbsp;&nbsp;    <asp:ImageButton ID="ele" runat="server" Height="187px" 
        CommandArgument="Electronics" Width="203px" onclick="ele_Click" 
    ImageUrl="~/uploads/ele.jpeg" />
    &nbsp;&nbsp
&nbsp;&nbsp
&nbsp;&nbsp;
&nbsp;&nbsp
&nbsp;&nbsp;
<asp:ImageButton ID="others" runat="server" Height="187px" 
        CommandArgument="others" Width="203px" onclick="others_Click" 
    ImageUrl="~/uploads/others.jpeg"  />

<br />
<h2>Current Auctions</h2>
<div class="product-container">
    <asp:Repeater ID="Repeater1" runat="server" 
        onitemcommand="Repeater1_ItemCommand">
       <ItemTemplate>
             <div class="product-card">
             <div class ="product-image">
      <asp:ImageButton ID="imgbutton"  runat="server" alt="ProductImage" ImageUrl='<%# Eval("ProductImage") %>' CssClass="product-image" />
 
</div> 
        
 <div class="product-info">
      <asp:HyperLink ID="lnkProductName" runat="server" Text='<%#Eval("ProductName") %>' NavigateUrl= '<%#"productdetails.aspx?ProductName=" + Eval("ProductName")%>' Target="_blank" />
  <h3 class="product-price"> <%#Eval("StartingPrice") %></h3>
   
       <p class="product-location"><%#Eval("Categorytype") %></p>
<p class="product-date"><%#Eval("AuctionStartTime","{0:dd MMM}") %></p>
              <p class="product-date"><strong>End On:</strong><%#Eval("AuctionEndTime","{0:dd MMM yyyy}") %></p>
            </div>
    </div>
 
 
 
              </ItemTemplate>
    </asp:Repeater>
    </div>
</asp:Content>
 
             



<asp:Content ID="Content4" runat="server" 
    contentplaceholderid="ContentPlaceHolder1">
       <div class="main" >
       <div class="logo-title" >
           <asp:ImageButton ID="ImageButton1" runat="server" Height="66px" 
               ImageUrl="~/uploads/1.jpeg" />
           <asp:Label ID="Label1" runat="server" Text="Online Auction System" Font-Bold="True" Font-Names="Comic Sans MS" ForeColor="White"></asp:Label>
           <asp:TextBox ID="TextBox1" runat="server" TextMode="Search" 
               placeholder="Search for Products.." Height="42px" Width="440px" 
               ontextchanged="TextBox1_TextChanged"></asp:TextBox>
         <asp:ImageButton ID="ImageButton2" runat="server" Height="39px" 
               onclick="ImageButton2_Click" ImageUrl="~/uploads/s.jpeg" />
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    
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

