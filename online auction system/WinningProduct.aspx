<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="WinningProduct.aspx.cs" Inherits="Online_Auction_System.WinningProduct" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<style type="text/css">
    .con
{
   
     margin-top:5%;
}
.winner-container 
{
    background:#ffffff;
    padding:20px;
    border-radius:8px;
    box-shadow:0px 4px 8px rgba(0,0,0,0.1);
    max-width:700px;
    text-algin:center;
    margin-bottom:12px;
    margin-left:500px;
   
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
    margin-bottom:15px;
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
    .table-style
    {
        margin-left: 0px;
    }
</style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="home" runat="server">
  <div class="con">
  <div class="winner-container" style="background-color: #ffffff" >
           <h2>Winning Products</h2>
           <label for = "productdl">Select Product:</label>
   
        <asp:DropDownList ID="productdl" runat="server" AutoPostBack="true" 
                   CssClass="dropdown aspNetDropDown" 
                   onselectedindexchanged="productdl_SelectedIndexChanged" >
               </asp:DropDownList>
             <div class="winner-box">
             <p><strong>Winner:</strong><asp:Label ID="lblWinner" runat="server" Text="No Winner Yet" CssClass="winner-label"></asp:Label></p>
               <p><strong>Winnning Bid:</strong><asp:Label ID="lblBid" runat="server" Text="0" CssClass="bid-label"></asp:Label></p>
                 <p><strong>Announcement Date:</strong><asp:Label ID="lblan" runat="server" Text="-" CssClass="winner-label"></asp:Label></p>

               </div> 
                 <h2>Past Bidders</h2>
    <asp:GridView ID="gvBidders" runat="server" CssClass="table-style" CellPadding="4" 
               ForeColor="#333333" GridLines= "None" 
               onselectedindexchanged="gvBidders_SelectedIndexChanged">
        <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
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
    </div></div>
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

