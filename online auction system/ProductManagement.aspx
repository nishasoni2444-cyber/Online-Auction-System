<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="ProductManagement.aspx.cs" Inherits="Online_Auction_System.ProductManagement" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
.table 
{
    margin-left:340px;
}

</style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="new" runat="server">
    <h2>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Products Management</h2>   <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
<br />
    <asp:Label ID="lblMessage" runat="server"></asp:Label>
    <asp:GridView ID="GridView2" runat="server" AllowSorting="True" 
        AutoGenerateColumns="False" CellPadding="4" DataKeyNames="ProductID" 
        DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None" 
        Height="245px" onselectedindexchanged="GridView2_SelectedIndexChanged" 
        style="margin-left: 352px" Width="714px">
        <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
            <asp:BoundField DataField="ProductID" HeaderText="ProductID" ReadOnly="True" 
                SortExpression="ProductID" />
            <asp:BoundField DataField="ProductName" HeaderText="ProductName" 
                SortExpression="ProductName" />
            <asp:BoundField DataField="CategoryID" HeaderText="CategoryID" 
                SortExpression="CategoryID" />
            <asp:BoundField DataField="Categorytype" HeaderText="Categorytype" 
                SortExpression="Categorytype" />
            <asp:BoundField DataField="Description" HeaderText="Description" 
                SortExpression="Description" />
                        <asp:TemplateField HeaderText="Image">
                <ItemTemplate>
                    <asp:Image ID="imgProduct" runat="server" ImageUrl='<%# Eval("ProductImage") %>' Width="50px" Height="50px"/>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:FileUpload ID="fileUpload" runat="server" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="AuctionStartTime" HeaderText="AuctionStartTime" 
                SortExpression="AuctionStartTime" />
            <asp:BoundField DataField="AuctionEndTime" HeaderText="AuctionEndTime" 
                SortExpression="AuctionEndTime" />
            <asp:BoundField DataField="StartingPrice" HeaderText="StartingPrice" 
                SortExpression="StartingPrice" />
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
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConflictDetection="CompareAllValues" 
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
        DeleteCommand="DELETE FROM [Product] WHERE [ProductID] = @original_ProductID AND [ProductName] = @original_ProductName AND [CategoryID] = @original_CategoryID AND [Categorytype] = @original_Categorytype AND [Description] = @original_Description AND [ProductImage] = @original_ProductImage AND [AuctionStartTime] = @original_AuctionStartTime AND [AuctionEndTime] = @original_AuctionEndTime AND [StartingPrice] = @original_StartingPrice" 
        InsertCommand="INSERT INTO [Product] ([ProductID], [ProductName], [CategoryID], [Categorytype], [Description], [ProductImage], [AuctionStartTime], [AuctionEndTime], [StartingPrice]) VALUES (@ProductID, @ProductName, @CategoryID, @Categorytype, @Description, @ProductImage, @AuctionStartTime, @AuctionEndTime, @StartingPrice)" 
        OldValuesParameterFormatString="original_{0}" 
        SelectCommand="SELECT [ProductID], [ProductName], [CategoryID], [Categorytype], [Description], [ProductImage], [AuctionStartTime], [AuctionEndTime], [StartingPrice] FROM [Product]" 
        UpdateCommand="UPDATE [Product] SET [ProductName] = @ProductName, [CategoryID] = @CategoryID, [Categorytype] = @Categorytype, [Description] = @Description, [ProductImage] = @ProductImage, [AuctionStartTime] = @AuctionStartTime, [AuctionEndTime] = @AuctionEndTime, [StartingPrice] = @StartingPrice WHERE [ProductID] = @original_ProductID AND [ProductName] = @original_ProductName AND [CategoryID] = @original_CategoryID AND [Categorytype] = @original_Categorytype AND [Description] = @original_Description AND [ProductImage] = @original_ProductImage AND [AuctionStartTime] = @original_AuctionStartTime AND [AuctionEndTime] = @original_AuctionEndTime AND [StartingPrice] = @original_StartingPrice">
        <DeleteParameters>
            <asp:Parameter Name="original_ProductID" Type="String" />
            <asp:Parameter Name="original_ProductName" Type="String" />
            <asp:Parameter Name="original_CategoryID" Type="String" />
            <asp:Parameter Name="original_Categorytype" Type="String" />
            <asp:Parameter Name="original_Description" Type="String" />
            <asp:Parameter Name="original_ProductImage" Type="String" />
            <asp:Parameter Name="original_AuctionStartTime" Type="DateTime" />
            <asp:Parameter Name="original_AuctionEndTime" Type="DateTime" />
            <asp:Parameter Name="original_StartingPrice" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="ProductID" Type="String" />
            <asp:Parameter Name="ProductName" Type="String" />
            <asp:Parameter Name="CategoryID" Type="String" />
            <asp:Parameter Name="Categorytype" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="ProductImage" Type="String" />
            <asp:Parameter Name="AuctionStartTime" Type="DateTime" />
            <asp:Parameter Name="AuctionEndTime" Type="DateTime" />
            <asp:Parameter Name="StartingPrice" Type="Decimal" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="ProductName" Type="String" />
            <asp:Parameter Name="CategoryID" Type="String" />
            <asp:Parameter Name="Categorytype" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="ProductImage" Type="String" />
            <asp:Parameter Name="AuctionStartTime" Type="DateTime" />
            <asp:Parameter Name="AuctionEndTime" Type="DateTime" />
            <asp:Parameter Name="StartingPrice" Type="Decimal" />
            <asp:Parameter Name="original_ProductID" Type="String" />
            <asp:Parameter Name="original_ProductName" Type="String" />
            <asp:Parameter Name="original_CategoryID" Type="String" />
            <asp:Parameter Name="original_Categorytype" Type="String" />
            <asp:Parameter Name="original_Description" Type="String" />
            <asp:Parameter Name="original_ProductImage" Type="String" />
            <asp:Parameter Name="original_AuctionStartTime" Type="DateTime" />
            <asp:Parameter Name="original_AuctionEndTime" Type="DateTime" />
            <asp:Parameter Name="original_StartingPrice" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
