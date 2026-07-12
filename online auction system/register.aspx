<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="Online_Auction_System.register" %>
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
          width:90%;
          height:90%;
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
            margin-right: 0px;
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
   h2 
    {
        margin-bottom:20px;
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

   <h2>Register</h2> 
            <asp:DropDownList ID="DropDownList1" runat="server" CssClass="input-box" Width="320px">
            <asp:ListItem Value="0">Select User Type</asp:ListItem>
                <asp:ListItem Value="Seller">Seller</asp:ListItem>
                <asp:ListItem Value="Buyer">Buyer</asp:ListItem>
              </asp:DropDownList>

         
         <asp:TextBox ID="fname" runat="server" placeholder="Firstname" CssClass="input-box"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ControlToValidate="fname" ErrorMessage="Enter First Name" Font-Size="Small" 
                ForeColor="Red"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" 
                runat="server" ErrorMessage="First Name can only contai letters and spaces" 
                ValidationExpression="^[A-Za-z\s]+$" Font-Size="Small" 
                ForeColor="Red" ControlToValidate="fname"></asp:RegularExpressionValidator>

                <asp:TextBox ID="lname" runat="server"  placeholder="Lastname"  CssClass="input-box"></asp:TextBox>
          
                 <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                    ControlToValidate="lname" ErrorMessage="Last Name can only contai letters and spaces" Font-Size="Small"  ValidationExpression="^[A-Za-z\s]+$"
                    ForeColor="Red">Enter Last Name</asp:RequiredFieldValidator><br />

                <asp:RegularExpressionValidator ID="RegularExpressionValidator3" 
                runat="server" 
                ValidationExpression="^[A-Za-z\s]+$" Font-Size="Small" 
                ForeColor="Red" ControlToValidate="lname"></asp:RegularExpressionValidator>

                <asp:TextBox ID="user" runat="server"  placeholder="Username"  CssClass="input-box" ></asp:TextBox>

                  <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                    ControlToValidate="user" ErrorMessage="Enter Username" Font-Size="Small" 
                    ForeColor="Red">Enter Username</asp:RequiredFieldValidator>

                   <asp:TextBox ID="pass" runat="server"  placeholder="Password" 
                TextMode="Password"  CssClass="input-box"></asp:TextBox>
            
                  
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                        ControlToValidate="pass" ErrorMessage="Enter Your Paaword" Font-Size="Small" 
                        ForeColor="Red">Enter Your Password</asp:RequiredFieldValidator>

                         <asp:TextBox ID="repass" runat="server"  placeholder="Confirm password"  CssClass="input-box"></asp:TextBox>
                       <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                            ControlToValidate="repass" ErrorMessage="Enter Your Confirm Password" 
                            Font-Size="Small" ForeColor="Red">Enter Your Confirm Password</asp:RequiredFieldValidator>

                           <asp:CompareValidator ID="CompareValidator1" runat="server" 
                            ControlToCompare="pass" ControlToValidate="repass" 
                            ErrorMessage="Password must be same" Font-Size="Small" ForeColor="Red">Password Must be same</asp:CompareValidator>
                        <asp:TextBox ID="email" runat="server"  placeholder="Email"  CssClass="input-box"></asp:TextBox>
                       
                              <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" 
                                ControlToValidate="email" ErrorMessage="Enter Your Email" Font-Size="Small" 
                                ForeColor="Red">Enter Your Email</asp:RequiredFieldValidator>
                              <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                                ControlToValidate="email" ErrorMessage="Enter Valid Email Id" Font-Size="Small" 
                                ForeColor="Red" 
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>

                                <div class="button-group">
                    <asp:Button ID="Button1" runat="server" onclick="Button1_Click" Text="Register" CssClass="btn" Height="35px" Widht="139px"  />
                             <asp:Button ID="Button2" runat="server" onclick="Button2_Click" Text="Clear"  CssClass="btn" Height="35px" Widht="139px" />
                             </div>
                                 </div>
                        </div>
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

