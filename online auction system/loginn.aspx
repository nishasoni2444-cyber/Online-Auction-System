<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="loginn.aspx.cs" Inherits="Online_Auction_System.loginn" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
         
    .outer-container 
    {
        height:100vh;
        background:url('');
        background-size:cover;
        display:flex;
        justify-content:center;
        align-items:center;
    }
    .container 
    {
        display:flex;
         align-items:center;
          justify-content:center;
          border-radius:10px;
          overflow:hidden;
          box-shadow: 0 4px 10px rgba(0,0,0,0.1);
          width:800px;
          height:500px;
    }
    .image-section 
    {
       
        flex:1;
        display:flex;
        justify-content:center;
          align-items:center;
       overflow:hidden;
    }
    .image-section img 
    {
        width: 100%;
        height:100%;
        object-fit:cover;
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
        max-width:300px;
        text-algin:center;
    }
    h2 
    {
        margin-bottom:20px;
    }
    .input-box 
    {
        width:100%;
        padding:10px;
        margin-bottom:15px;
        border-radius: 5px;
        font-size:16px;
    }
    .button-group 
    {
        disply:flex;
        justify-content: space-between;
    }
    .btn 
    {
          width:48%;
        padding:10px;
    border:none;
          background-color: #28a745;
          color:White;
          border-radius: 5px;
          cursor:pointer;
          font-size:16px;
    }
    .btn:hover 
    {
        background-color:#218838;
    }
    .link-group a 
    {
        font-size:14px;
        color:#007bff;
        text-decoration:none;
    }
    .link-group a.:hover 
    {
        text-decoration:underline;
    }
         </style>
 
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="home" runat="server">
    <div class="outer-container">
    <div class="container">
    <div class ="image-section">
        <asp:Image ID="Image1" runat="server" 
            ImageUrl="~/uploads/online-auction-software.jpeg" /></div>
        <div class="login-section">
        <div class="login-form">

    <h2>Login</h2>
            <asp:DropDownList ID="DropDownList1" runat="server" CssClass="input-box" Width="320px">
            <asp:ListItem Value="0">Select User Type</asp:ListItem>
                <asp:ListItem Value="Seller">Seller</asp:ListItem>
                <asp:ListItem Value="Buyer">Buyer</asp:ListItem>
            <asp:ListItem Value="Admin">Admin</asp:ListItem>
          
            </asp:DropDownList>
     <asp:TextBox ID="user" runat="server" CssClass="input-box" ></asp:TextBox>
     <asp:TextBox ID="pass" runat="server" CssClass="input-box" 
            TextMode="Password"></asp:TextBox>
           <div class="button-group">
         
                <asp:Button ID="Button1" runat="server" Text="Login" CssClass= "btn"
                onclick="Button1_Click" />
                 <asp:Button ID="Button2" runat="server" Text="Register"  CssClass="btn" 
                    onclick="Button2_Click" PostBackUrl="~/register.aspx" />
                  </div>
               <div class="link-group">
              
                  <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/forgetpassword.aspx">Forget Password?</asp:HyperLink>
              </div>
         </div>
       </div></div>
   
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
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    <br />
         
              <asp:Menu ID="Menu1" runat="server" Orientation="Horizontal" StaticSubMenuIndent="10px"
          ForeColor="White" DynamicHorizontalOffset="2" Font-Bold="true" Font-Names="Comic Sans MS" Font-Size="Medium">
           <DynamicHoverStyle BackColor="#284E98" ForeColor="White" />
             <DynamicMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px" />
             <DynamicMenuStyle BackColor="#B5C7DE" />
             <DynamicSelectedStyle BackColor="#507CD1"/>
          
               <Items>
                 <asp:MenuItem Text="Home" Value="Home" NavigateUrl="~/Buyer.aspx"></asp:MenuItem>
                 <asp:MenuItem Text="Login" Value="Login" NavigateUrl="~/loginn.aspx"></asp:MenuItem>
                 <asp:MenuItem NavigateUrl="~/register.aspx" Text="Registration" 
                       Value="Registration">
                 </asp:MenuItem>
             </Items>
            
            <StaticHoverStyle BackColor="#333333" ForeColor="White"  BorderColor="#999999" />
            <StaticMenuItemStyle HorizontalPadding ="5px" VerticalPadding="2px" />
                  <StaticSelectedStyle BackColor="#070CD1" />
            </asp:Menu>
       </div>
     
         </div>
    </asp:Content>

