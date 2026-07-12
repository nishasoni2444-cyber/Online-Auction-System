<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="payment.aspx.cs" Inherits="Online_Auction_System.payment" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
  <style type="text/css">
      
      body 
      {
          font-family:Arial;
          background-Color:#eaeef1;
      }
      .container 
      {
          width:50%;
          margin:0 auto;
          background:#ffffff;
          padding:20px;
          border-radius:10px;
          margin-top:50px;
      }
      .form-g 
      {
          margin-bottom:15px;
      }
      label 
      {
          font-weight:bold;
          display:block;
          margin-top:5px;
          color:#333;
      }
      .form-control 
      {
          width:100%;
          padding:8px;
          margin-top:5px;
          border:1px solid #ccc;
          border-radius:5px;
      }
      #chkCOD 
      {
          margin-right:10px;
      }
      .btn-primary 
      {
          background-color:#265073;
          color:#fff;
          border:none;
          padding:10px 20px;
          border-radius:5px;
          cursor:pointer;
          width:100%;
      }
      .btn-primary:hover 
      {
          background-color:#45A049;
      }
      
      
      
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="home" runat="server">
<div class="container">
<h2>COD Payment Form</h2>
<div class="form-g">
<label for = "winnerid">Winner ID:</label>
    <asp:TextBox ID="winnnerid" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
    </div>
    <div class="form-g">
<label for = "pname">Product Name:</label>
    <asp:TextBox ID="pname" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
    </div>
       <div class="form-g">
<label for = "amount">Amount:</label>
    <asp:TextBox ID="amount" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
    </div>
     <div class="form-g">
         <asp:Label ID="lnlNote" runat="server" Text="Please select COD to Confirm Payment" ForeColor="Red" Visible="false"></asp:Label>
              </div>
       <div class="form-g">
       <asp:CheckBox ID="chkCOD" runat="server" AutoPostBack="true" />
       <label for="chkCOD">Select COD (CASH onDelivery)</label>
            </div>
    <div class="form-g">
        <asp:Button ID="Button1" runat="server" Text="Submit Payment" 
            CssClass="btn-primary btn-primary" Visible="false" onclick="Button1_Click"/>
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
                 <asp:MenuItem Text="Home" Value="Home" NavigateUrl="~/Seller.aspx"></asp:MenuItem>
                 <asp:MenuItem Text="Place Bid" Value="Place Bid"></asp:MenuItem>
                 <asp:MenuItem Text="Winning Product" Value="Winning Product"></asp:MenuItem>
                 <asp:MenuItem NavigateUrl="~/Addproduct.aspx" Text="Payment" Value="Product">
                 </asp:MenuItem>
                 <asp:MenuItem NavigateUrl="~/WebForm1.aspx" Text="Log out" Value="Log out">
                 </asp:MenuItem>
             </Items>
            
            <StaticHoverStyle BackColor="#333333" ForeColor="White"  BorderColor="#999999" />
            <StaticMenuItemStyle HorizontalPadding ="5px" VerticalPadding="2px" />
                  <StaticSelectedStyle BackColor="#070CD1" />
            </asp:Menu>
       </div>
     
         </div>
    </asp:Content>

