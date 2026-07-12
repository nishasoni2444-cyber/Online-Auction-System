<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Category.aspx.cs" Inherits="online_auction_system.Category" %>
<asp:Content ID="Content2" ContentPlaceHolderID="Category" runat="server">
    <p style="height: 45px; text-align: left;">
        <asp:Label ID="Label2" runat="server" Text="Category-Menu" Font-Bold="True" 
            Font-Names="Comic Sans MS" Font-Size="Larger" style="text-align: center"></asp:Label>
        &nbsp;<asp:Menu ID="Menu1" runat="server" CssClass="menu">
        <Items>
            <asp:MenuItem Text="Art" Value="Art">
                <asp:MenuItem Text="New Item" Value="New Item"></asp:MenuItem>
                <asp:MenuItem Text="New Item" Value="New Item"></asp:MenuItem>
                <asp:MenuItem Text="New Item" Value="New Item">
                    <asp:MenuItem Text="New Item" Value="New Item"></asp:MenuItem>
                </asp:MenuItem>
            </asp:MenuItem>
            <asp:MenuItem Text="New Item" Value="New Item"></asp:MenuItem>
            <asp:MenuItem Text="New Item" Value="New Item"></asp:MenuItem>
        </Items>
        </asp:Menu>
    </p>

</asp:Content>
<asp:Content ID="Content3" runat="server" contentplaceholderid="MainContent">
 
</asp:Content>

