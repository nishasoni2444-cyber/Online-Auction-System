<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Contactus.aspx.cs" Inherits="Online_Auction_System.Contactus" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<style type ="text/css">
    .container
    {
        width:50%;
        margin: 0 auto;
        border-radius:10px;
        margin-top:2%;
    }

.contact-form 
{
 
    background-color:#f9f9f9;
    padding:30px;
    border-radius:12px;
    box-shadow:0 4px 10px rgba(0,0,0,0.1);
    max-width:500px;
    margin:0 auto;
}
.contact-form label 
{
    font-weight:bold;
    display:block;
    margin-top:5px;
   
}
.contact-form .form-control 
{
    width:100%;
    padding:8px;
    margin-top:5px;
     border:1px solid #ccc;
    border-radius:6px;
}
.contact-form .btn-primary 
{
    background-color:#0078ff;
    color:#fff;
    padding:10px 20px;
    border:none;
    border-radius:6px;
    margin-top:15px;
    cursor:pointer;
    width:100%;
}
.contact-form .btn-primary:hover 
{
    background-color:#005ecb;
}
.status-message 
{
    margin-top:15px;
    text-align:center;
    font-weight:bold;
}

    .style1
    {
        text-align: center;
    }

</style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="home" runat="server">
<div class="container">
<div class="contact-form">
<h2 class="style1">Contact Us</h2>
    <asp:Label ID="Name" runat="server" Text="Name">
    </asp:Label>
    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" required="true"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
        ErrorMessage="Name is Required" ControlToValidate="txtName" Display="Dynamic" 
        ForeColor="Red"></asp:RequiredFieldValidator><br />
         <asp:Label ID="Label2" runat="server" Text="Email">
         </asp:Label>
   <asp:TextBox ID="email" runat="server" CssClass="form-control" required="true"></asp:TextBox>

    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
        ErrorMessage="Email is Required" ControlToValidate="email" Display="Dynamic" 
        ForeColor="Red"></asp:RequiredFieldValidator><br />
    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
        ErrorMessage="Invalid Email Format" ControlToValidate="email" Display="Dynamic" 
        ForeColor="Red" 
        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
    <br />
       <asp:Label ID="subject" runat="server" Text="Subject">
         </asp:Label>
   <asp:TextBox ID="txtsubject" runat="server" CssClass="form-control" required="true"></asp:TextBox>

    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
        ErrorMessage="Subject is Required" ControlToValidate="txtsubject" Display="Dynamic" 
        ForeColor="Red"></asp:RequiredFieldValidator><br />
     
     <asp:Label ID="msg" runat="server" Text="Message">
         </asp:Label>
   <asp:TextBox ID="message" runat="server" CssClass="form-control" required="true" TextMode="Multiline" Rows="5"></asp:TextBox>

        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
        ErrorMessage="Message is Required" ControlToValidate="message" Display="Dynamic" 
        ForeColor="Red"></asp:RequiredFieldValidator><br />
    <asp:Button ID="Button1" runat="server" Text="Submit" BackColor="#265073" CssClass="btn btn-primary"
        onclick="Button1_Click" />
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
          ForeColor="White" DynamicHorizontalOffset="2" Font-Bold="true" 
               Font-Names="Comic Sans MS" Font-Size="Medium" 
               onmenuitemclick="Menu1_MenuItemClick">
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
                 <asp:MenuItem Text="Contact us" Value="Contact us" NavigateUrl="~/Contactus.aspx">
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


