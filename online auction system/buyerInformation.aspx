<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="buyerInformation.aspx.cs" Inherits="Online_Auction_System.buyerInformation" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
    body 
    {
        font-family:Arial,sans-serif;
        background-color:#f0f4f8;
        color:#333;
       
        display:flex;
        align-items:center;
        justify-content:center;
        height:100vh;
    }
    
    
    .container 
    {
     margin-right:301px;
     width:200%;
     max-width:700px;
    background:#ffffff;
    padding:30px;
    border-radius:15px;
    box-shadow:0 4px 15px rgba(0,0,0,0.1);
    margin-top:50px;
      
    }
    h2
    {
        text-align:center;
        color:#265073;
        margin-bottom:20px;
    }
    label 
    {
       font-weight:600;
       display:block;
       margin-top:12px;
       margin-bottom:5px;
       
    }
    input:focus,select:focus,textarea:focus 
    {
      border-color:#265073;
      outline:none;
      box-shadow:0 0 5px rgba(38,80,115,3.0);
     }
       
     .btn-submit 
    {
        width:100%;
       background-color:#1b5e20;
       color:White;
       padding:12px;
       border:none;
       cursor:pointer;
       margin-top:20px;
       font-weight:600;
       text-transform:uppercase;
       transition:background 0.3s ease-in-out;
    
    }
    .btn-submit:hover 
    {
        background-color:#145a32;
    }
    .input-field 
    {
        background-color:#f9f9f9;
        border:2px solid #d3d3d3;
        width:100%;
        height:25px;
                                                         
    }
      .dropdown 
    {
        background-color:#ffffff;
        border:2px solid #d3d3d3;
    }
    
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div class="container">
    <h2 style="color:#265073">Buyer Information</h2>
  
    <div class="from-group">
    <label>Buyer Name:</label>
        <asp:TextBox ID="fullname" runat="server"  CssClass="input-field" required="true"></asp:TextBox>
    </div>

     <div class="from-group">
    <label>Phone Number:</label>
        <asp:TextBox ID="number" runat="server"  required="true"  CssClass="input-field"></asp:TextBox>
    </div>
        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" CssClass="input-field"
            ErrorMessage="Please enter a valid hone number" ControlToValidate="number" 
            ForeColor="Red" ValidationExpression="^\d{10}$"></asp:RegularExpressionValidator>
            <br />
        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"  CssClass="input-field" ErrorMessage="Phone number is required" ControlToValidate="number" ForeColor="Red"></asp:RequiredFieldValidator>
   
  
     <div class="from-group">
    <label>Email:</label>
        <asp:TextBox ID="email" runat="server" CssClass="input-field" required="true" TextMode="Email" ></asp:TextBox>
    </div>

      <div class="from-group">
    <label>Address:</label>
          <asp:TextBox ID="address" runat="server" CssClass="input-field"  required="true"></asp:TextBox>
          <br />
          <br />
           <asp:TextBox ID="city" runat="server" CssClass="input-field"  required="true" placeholder="City"></asp:TextBox>
          <br />
          <br />
          <asp:TextBox ID="Pincode" runat="server"  CssClass="input-field"  
              required="true" placeholder="PinCode"></asp:TextBox>
               </div>

    <div class="from-group">
    <label>Max Budget:</label>
        <asp:TextBox ID="budget" runat="server" CssClass="input-field" required="true" 
            TextMode="Number" ></asp:TextBox>
    </div>
     <div class="from-group">
    <label>Product Category Type:</label>
    

   
 <asp:DropDownList ID="DropDownList1" runat="server"   CssClass="input-field">
 <asp:ListItem>Art</asp:ListItem>
 <asp:ListItem>Electronics</asp:ListItem>
 <asp:ListItem>Furniture</asp:ListItem>
  <asp:ListItem>Others Items</asp:ListItem>
 
      </asp:DropDownList>
    </div>
    <asp:Button ID="Button1" runat="server" Text="Submit" CssClass="btn-submit" 
            BackColor="#265073" onclick="Button1_Click" />
    </div>
  
    </form>
</body>
</html>
