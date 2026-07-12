<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Online_Auction_System.Dashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
  <style type="text/css">


.dashboard-stats 
{
    display:flex;
    gap:15px;
    margin:20px;
    flex-wrap:wrap;
    justify-content:center;
    padding:20px;
}
.stat-card
{
    flex:1 1calc(25% -20px);
    max-width:260px;
    background-color:#ffffff;
    border:1px solid #ddd;
    border-radius:8px;
    padding:15px;
    text-align:center;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    transition:0.3s ease-in-out;
}
.stat-card:hover 
{
    transform:translateY(-5px);
    box-shadow:0 6px 10px rgba(0,0,0,0.15);
}
.stat-card h3 
{
    margin-bottom:10px;
    font-size:16px;
    color:#265073;
    font-weight:bold;
}
.stat-card p 
{
    
    font-size:20px;
    color:#333;
    font-weight:bold;
}
  @media(max-width:1024px) 
  {
  .dashboard-stats 
  {
      justify-content:space-evenly;
  }
  .stat-card 
  {
      flex:1 1 calc(50% -20px);
  }
}
@media(max-width:600px) 
{
     {
      flex:1 1 calc(50% -20px);
  }
}
</style>
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="new">

<div class="dashboard-stats">
<div class="stat-card" style="margin-left:314px;">
<h3>Total Users</h3>
<p>
    <asp:Label ID="lblTotalUsers" runat="server" ></asp:Label></p>
    </div>
    <div class="stat-card">

<h3>Total Products</h3><p>
   &nbsp;&nbsp&nbsp; <asp:Label ID="lblTotalproduct" runat="server" ></asp:Label></p>
    </div>

 <div class="stat-card">
 <h3>Active Auctions</h3><p>
  <asp:Label ID="lblActiveproduct" runat="server"></asp:Label></p>
    </div>
    
 <div class="stat-card">
<h3>Total Bids</h3><p>
    <asp:Label ID="lblTotalBids" runat="server"></asp:Label></p>
    </div>

 <div class="stat-card">
<h3>Total Revenue</h3><p> &nbsp;
    <asp:Label ID="Label3" runat="server"></asp:Label></p>
    </div>
    </div>


        </asp:Content>

            