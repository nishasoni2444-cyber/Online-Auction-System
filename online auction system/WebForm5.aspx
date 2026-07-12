<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm5.aspx.cs" Inherits="online_auction_system.WebForm5" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
         
</head>
<body>
    <form id="form1" runat="server">

      <div class="outer-container">
        <div class="container">
            <!-- Left side Image Section -->
            <div class="image-section">
                <img src="img/1home.jpg" alt="Auction" />
            </div>

            <!-- Right side Login Form Section -->
            <div class="login-section">
                <div class="login-form">
                <h2>Register Here </h2>
                  <asp:TextBox ID="user" runat="server" CssClass="input-box" placeholder="Username"></asp:TextBox>


<asp:TextBox ID="ftxt" runat="server"  CssClass="input-box" placeholder="Firstname"> </asp:TextBox>
<asp:TextBox ID="ltxt" runat="server"  CssClass="input-box" placeholder="Lastname"></asp:TextBox>

<asp:TextBox ID="pass" runat="server" TextMode="Password"  CssClass="input-box" placeholder="Password" ></asp:TextBox>

<asp:TextBox ID="repass" runat="server" CssClass="input-box" placeholder="Confirm Password" 
                        CausesValidation="True" ControlToCompare="pass" ></asp:TextBox>
<asp:TextBox ID="email"  runat="server" CssClass="input-box" placeholder="Email" TextMode="Email"></asp:TextBox>

                    <div class="button-group">
<asp:Button ID="btnRegister" runat="server" onclick="btnRegister_Click" 
                Text="Register" CssClass="btn" placeholder="Email" />

            <asp:Button ID="btnclr" runat="server" CssClass="btn" 
                OnClick="btnRegister_Click" Text="Clear"/>
                
                    <div class="link-group">
<asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/loginn.aspx">HyperLink</asp:HyperLink>
</div>
   
<asp:Label ID="Label1" runat="server" Font-Bold="True"></asp:Label>
</div>
</div>
        </div>
        </div></div>
    </form>
   
</body>
</html>
