<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="categoryadd.aspx.cs" Inherits="Online_Auction_System.categoryadd" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
body 
{
    font-family:'Helvetica Neue',Arial , sans-serif;
    margin:0;
    padding:0;
    background-color:#eaeef1;
}
table 
{
    background-color:#ffffff;
    border:1px solid #ccc;
    border-collapse:collapse;
    max-width:900px;
    margin:20px auto;
    border-radius:8px;
    box-shadow:0 4px 15px rgba(0,0,0,0.2);
    
}
input[type="submit"] 
{
    background-color:#007bff;
    color:White;
    border:none;
    padding:10px 15px;
    border-radius:5px;
    cursor:pointer;
    
}
button:hover,
input[type="submit"]:hover 
{
    background-color:#0056b3;
}

.style1 
{
   height:45px;
   text-align:justify;
   width:712px;
}
 .style3 
{
   height:46px;
   text-align:justify;
   width:712px;
}
.style4
{
   height:26px;
   
}
.login-section 
{
    flex:1;
    display:flex;
    justify-content:center;
    align-items:center;
    padding:20px;
    background-color:rgba(255,255,255,0.8);
    height:100%;
}
.login-form 
{
    width:100%;
    max-width:500px;
    text-align:center;
}
.style5
{
    height:46px;
    text-align:center;
    width:712px;
}
th 
{
    background-color:#007bff;
    color:White;
    padding:12px;
    border-top-left-radius:8px;
    border-top-right-radius:8px;
}
</style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="home" runat="server">
    <p><br /><br /><br /></p>
 <table border="2" align="center" style="height:397px; width:633px;margin-top:2px;">
  <div class="login-form" style="position:static; z-index:auto">
  <tr>
  <th colspan="2" class="style4" style="background-color:#265073;">Category of Product</th></tr>

  <tr><td class="style3">
  <label for="productName">&nbsp;&nbsp; CategoryID&nbsp;&nbsp;</label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    <asp:TextBox ID="catid" runat="server" Height="35px"
  width="69%" ReadOnly="true" ontextchanged="catid_TextChanged"></asp:TextBox> </td></tr>
  <tr><td class="style1">
 &nbsp;&nbsp; Category Type&nbsp;&nbsp;
 <asp:DropDownList ID="DropDownList1" runat="server" Height="58px" Width="69%" 
          style="margin-top:0px; margin-bottom:0px" AutoPostBack="true" 
          onselectedindexchanged="DropDownList1_SelectedIndexChanged">
 <asp:ListItem>Art</asp:ListItem>
 <asp:ListItem>Electronics</asp:ListItem>
 <asp:ListItem>Furniture</asp:ListItem>
  <asp:ListItem>Others Items</asp:ListItem>
 
      </asp:DropDownList>
      <br />
      <br />
  </td></tr>
  <tr><td class="style5">
      <asp:Button ID="Button1" runat="server" Text="Submit" Height="44px" 
          Width="145px" BackColor="#265073" Font-Bold="true" ForeColor="White" 
          onclick="Button1_Click1"/>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
      <asp:Button ID="Button2"
          runat="server" Text="Clear" Width="145px" BackColor="#265073" Font-Bold="true"  /></td></tr>
  </div>

  </table>
  <br />
  <br />
  <br />
  <br />
  <br />

</asp:Content>
<asp:Content ID="Content4" runat="server" 
    contentplaceholderid="ContentPlaceHolder1">
       <div class="main" >
       <div class="logo-title" >
           <asp:ImageButton ID="ImageButton1" runat="server" Height="66px" 
               ImageUrl="~/uploads/1.jpeg" />
           <asp:Label ID="Label1" runat="server" Text="Online Auction System" Font-Bold="True" Font-Names="Comic Sans MS" ForeColor="White"></asp:Label>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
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

