<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Bidmanagement.aspx.cs" Inherits="Online_Auction_System.Bidmanagement" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .table
        {
            margin-left: 638px;
        }
    .style1
    {
        text-align: center;
    }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="new" runat="server">
    <p class="style1">
        <h2 class="style1">Bid Management</h2>
    <asp:GridView ID="GridView1" runat="server" AllowSorting="True" 
        AutoGenerateColumns="False" CellPadding="4" DataKeyNames="BidId" 
        DataSourceID="SqlDataSource2" ForeColor="#333333" GridLines="None" 
        style="margin-left: 864px">
        <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
            <asp:BoundField DataField="BidId" HeaderText="BidId" InsertVisible="False" 
                ReadOnly="True" SortExpression="BidId" />
            <asp:BoundField DataField="BidAmount" HeaderText="BidAmount" 
                SortExpression="BidAmount" />
            <asp:BoundField DataField="ProductName" HeaderText="ProductName" 
                SortExpression="ProductName" />
            <asp:BoundField DataField="BidTime" HeaderText="BidTime" 
                SortExpression="BidTime" />
            <asp:BoundField DataField="FullName" HeaderText="FullName" 
                SortExpression="FullName" />
        </Columns>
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
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
        ConflictDetection="CompareAllValues" 
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
        DeleteCommand="DELETE FROM [Bid] WHERE [BidId] = @original_BidId AND [BidAmount] = @original_BidAmount AND [ProductName] = @original_ProductName AND [BidTime] = @original_BidTime AND [FullName] = @original_FullName" 
        InsertCommand="INSERT INTO [Bid] ([BidAmount], [ProductName], [BidTime], [FullName]) VALUES (@BidAmount, @ProductName, @BidTime, @FullName)" 
        OldValuesParameterFormatString="original_{0}" 
        SelectCommand="SELECT [BidId], [BidAmount], [ProductName], [BidTime], [FullName] FROM [Bid]" 
        UpdateCommand="UPDATE [Bid] SET [BidAmount] = @BidAmount, [ProductName] = @ProductName, [BidTime] = @BidTime, [FullName] = @FullName WHERE [BidId] = @original_BidId AND [BidAmount] = @original_BidAmount AND [ProductName] = @original_ProductName AND [BidTime] = @original_BidTime AND [FullName] = @original_FullName">
        <DeleteParameters>
            <asp:Parameter Name="original_BidId" Type="Int32" />
            <asp:Parameter Name="original_BidAmount" Type="Decimal" />
            <asp:Parameter Name="original_ProductName" Type="String" />
            <asp:Parameter Name="original_BidTime" Type="DateTime" />
            <asp:Parameter Name="original_FullName" Type="String" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="BidAmount" Type="Decimal" />
            <asp:Parameter Name="ProductName" Type="String" />
            <asp:Parameter Name="BidTime" Type="DateTime" />
            <asp:Parameter Name="FullName" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="BidAmount" Type="Decimal" />
            <asp:Parameter Name="ProductName" Type="String" />
            <asp:Parameter Name="BidTime" Type="DateTime" />
            <asp:Parameter Name="FullName" Type="String" />
            <asp:Parameter Name="original_BidId" Type="Int32" />
            <asp:Parameter Name="original_BidAmount" Type="Decimal" />
            <asp:Parameter Name="original_ProductName" Type="String" />
            <asp:Parameter Name="original_BidTime" Type="DateTime" />
            <asp:Parameter Name="original_FullName" Type="String" />
        </UpdateParameters>
    </asp:SqlDataSource>
    </p>
    <p style="text-align: center">
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConflictDetection="CompareAllValues" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            DeleteCommand="DELETE FROM [Bid] WHERE [BidId] = @original_BidId AND [BidAmount] = @original_BidAmount AND [ProductName] = @original_ProductName AND [BidTime] = @original_BidTime AND [FullName] = @original_FullName" 
            InsertCommand="INSERT INTO [Bid] ([BidAmount], [ProductName], [BidTime], [FullName]) VALUES (@BidAmount, @ProductName, @BidTime, @FullName)" 
            OldValuesParameterFormatString="original_{0}" 
            SelectCommand="SELECT [BidId], [BidAmount], [ProductName], [BidTime], [FullName] FROM [Bid]" 
            UpdateCommand="UPDATE [Bid] SET [BidAmount] = @BidAmount, [ProductName] = @ProductName, [BidTime] = @BidTime, [FullName] = @FullName WHERE [BidId] = @original_BidId AND [BidAmount] = @original_BidAmount AND [ProductName] = @original_ProductName AND [BidTime] = @original_BidTime AND [FullName] = @original_FullName">
            <DeleteParameters>
                <asp:Parameter Name="original_BidId" Type="Int32" />
                <asp:Parameter Name="original_BidAmount" Type="Decimal" />
                <asp:Parameter Name="original_ProductName" Type="String" />
                <asp:Parameter Name="original_BidTime" Type="DateTime" />
                <asp:Parameter Name="original_FullName" Type="String" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="BidAmount" Type="Decimal" />
                <asp:Parameter Name="ProductName" Type="String" />
                <asp:Parameter Name="BidTime" Type="DateTime" />
                <asp:Parameter Name="FullName" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="BidAmount" Type="Decimal" />
                <asp:Parameter Name="ProductName" Type="String" />
                <asp:Parameter Name="BidTime" Type="DateTime" />
                <asp:Parameter Name="FullName" Type="String" />
                <asp:Parameter Name="original_BidId" Type="Int32" />
                <asp:Parameter Name="original_BidAmount" Type="Decimal" />
                <asp:Parameter Name="original_ProductName" Type="String" />
                <asp:Parameter Name="original_BidTime" Type="DateTime" />
                <asp:Parameter Name="original_FullName" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>
        &nbsp;</p>
</asp:Content>
