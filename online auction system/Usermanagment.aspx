<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Usermanagment.aspx.cs" Inherits="Online_Auction_System.Usermanagment" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .style1
    {
        text-align: center;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="new">
            <p style="font-family: 'Comic Sans MS'; font-size: large; font-weight: bold">
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
            <p class="style1" style="font-size: large">
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<strong>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Total &nbsp;Users Registration</strong></p>
            <p class="style1">
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                    CellPadding="4" DataSourceID="SqlDataSource2" ForeColor="#333333" 
                    GridLines="None" Height="183px" style="margin-left: 531px" Width="638px" 
                    AllowSorting="True" DataKeyNames="UserId">
                    <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="UserId" HeaderText="UserId" InsertVisible="False" 
                            ReadOnly="True" SortExpression="UserId" />
                        <asp:BoundField DataField="UserType" HeaderText="UserType" 
                            SortExpression="UserType" />
                        <asp:BoundField DataField="Username" HeaderText="Username" 
                            SortExpression="Username" />
                        <asp:BoundField DataField="Firstname" HeaderText="Firstname" 
                            SortExpression="Firstname" />
                        <asp:BoundField DataField="Lastname" HeaderText="Lastname" 
                            SortExpression="Lastname" />
                        <asp:BoundField DataField="Password" HeaderText="Password" 
                            SortExpression="Password" />
                        <asp:BoundField DataField="RePassword" HeaderText="RePassword" 
                            SortExpression="RePassword" />
                        <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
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
                    DeleteCommand="DELETE FROM [register] WHERE [UserId] = @original_UserId AND [UserType] = @original_UserType AND [Username] = @original_Username AND [Firstname] = @original_Firstname AND [Lastname] = @original_Lastname AND [Password] = @original_Password AND [RePassword] = @original_RePassword AND [Email] = @original_Email" 
                    InsertCommand="INSERT INTO [register] ([UserType], [Username], [Firstname], [Lastname], [Password], [RePassword], [Email]) VALUES (@UserType, @Username, @Firstname, @Lastname, @Password, @RePassword, @Email)" 
                    OldValuesParameterFormatString="original_{0}" 
                    SelectCommand="SELECT [UserId], [UserType], [Username], [Firstname], [Lastname], [Password], [RePassword], [Email] FROM [register]" 
                    UpdateCommand="UPDATE [register] SET [UserType] = @UserType, [Username] = @Username, [Firstname] = @Firstname, [Lastname] = @Lastname, [Password] = @Password, [RePassword] = @RePassword, [Email] = @Email WHERE [UserId] = @original_UserId AND [UserType] = @original_UserType AND [Username] = @original_Username AND [Firstname] = @original_Firstname AND [Lastname] = @original_Lastname AND [Password] = @original_Password AND [RePassword] = @original_RePassword AND [Email] = @original_Email">
                    <DeleteParameters>
                        <asp:Parameter Name="original_UserId" Type="Int32" />
                        <asp:Parameter Name="original_UserType" Type="String" />
                        <asp:Parameter Name="original_Username" Type="String" />
                        <asp:Parameter Name="original_Firstname" Type="String" />
                        <asp:Parameter Name="original_Lastname" Type="String" />
                        <asp:Parameter Name="original_Password" Type="String" />
                        <asp:Parameter Name="original_RePassword" Type="String" />
                        <asp:Parameter Name="original_Email" Type="String" />
                    </DeleteParameters>
                    <InsertParameters>
                        <asp:Parameter Name="UserType" Type="String" />
                        <asp:Parameter Name="Username" Type="String" />
                        <asp:Parameter Name="Firstname" Type="String" />
                        <asp:Parameter Name="Lastname" Type="String" />
                        <asp:Parameter Name="Password" Type="String" />
                        <asp:Parameter Name="RePassword" Type="String" />
                        <asp:Parameter Name="Email" Type="String" />
                    </InsertParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="UserType" Type="String" />
                        <asp:Parameter Name="Username" Type="String" />
                        <asp:Parameter Name="Firstname" Type="String" />
                        <asp:Parameter Name="Lastname" Type="String" />
                        <asp:Parameter Name="Password" Type="String" />
                        <asp:Parameter Name="RePassword" Type="String" />
                        <asp:Parameter Name="Email" Type="String" />
                        <asp:Parameter Name="original_UserId" Type="Int32" />
                        <asp:Parameter Name="original_UserType" Type="String" />
                        <asp:Parameter Name="original_Username" Type="String" />
                        <asp:Parameter Name="original_Firstname" Type="String" />
                        <asp:Parameter Name="original_Lastname" Type="String" />
                        <asp:Parameter Name="original_Password" Type="String" />
                        <asp:Parameter Name="original_RePassword" Type="String" />
                        <asp:Parameter Name="original_Email" Type="String" />
                    </UpdateParameters>
                </asp:SqlDataSource>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                    
                    SelectCommand="SELECT [UserId], [UserType], [Username], [Firstname], [Lastname], [Password], [RePassword], [Email] FROM [register]" 
                    ConflictDetection="CompareAllValues" 
                    DeleteCommand="DELETE FROM [register] WHERE [UserId] = @original_UserId AND [UserType] = @original_UserType AND [Username] = @original_Username AND [Firstname] = @original_Firstname AND [Lastname] = @original_Lastname AND [Password] = @original_Password AND [RePassword] = @original_RePassword AND [Email] = @original_Email" 
                    InsertCommand="INSERT INTO [register] ([UserType], [Username], [Firstname], [Lastname], [Password], [RePassword], [Email]) VALUES (@UserType, @Username, @Firstname, @Lastname, @Password, @RePassword, @Email)" 
                    OldValuesParameterFormatString="original_{0}" 
                    UpdateCommand="UPDATE [register] SET [UserType] = @UserType, [Username] = @Username, [Firstname] = @Firstname, [Lastname] = @Lastname, [Password] = @Password, [RePassword] = @RePassword, [Email] = @Email WHERE [UserId] = @original_UserId AND [UserType] = @original_UserType AND [Username] = @original_Username AND [Firstname] = @original_Firstname AND [Lastname] = @original_Lastname AND [Password] = @original_Password AND [RePassword] = @original_RePassword AND [Email] = @original_Email">
                    <DeleteParameters>
                        <asp:Parameter Name="original_UserId" Type="Int32" />
                        <asp:Parameter Name="original_UserType" Type="String" />
                        <asp:Parameter Name="original_Username" Type="String" />
                        <asp:Parameter Name="original_Firstname" Type="String" />
                        <asp:Parameter Name="original_Lastname" Type="String" />
                        <asp:Parameter Name="original_Password" Type="String" />
                        <asp:Parameter Name="original_RePassword" Type="String" />
                        <asp:Parameter Name="original_Email" Type="String" />
                    </DeleteParameters>
                    <InsertParameters>
                        <asp:Parameter Name="UserType" Type="String" />
                        <asp:Parameter Name="Username" Type="String" />
                        <asp:Parameter Name="Firstname" Type="String" />
                        <asp:Parameter Name="Lastname" Type="String" />
                        <asp:Parameter Name="Password" Type="String" />
                        <asp:Parameter Name="RePassword" Type="String" />
                        <asp:Parameter Name="Email" Type="String" />
                    </InsertParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="UserType" Type="String" />
                        <asp:Parameter Name="Username" Type="String" />
                        <asp:Parameter Name="Firstname" Type="String" />
                        <asp:Parameter Name="Lastname" Type="String" />
                        <asp:Parameter Name="Password" Type="String" />
                        <asp:Parameter Name="RePassword" Type="String" />
                        <asp:Parameter Name="Email" Type="String" />
                        <asp:Parameter Name="original_UserId" Type="Int32" />
                        <asp:Parameter Name="original_UserType" Type="String" />
                        <asp:Parameter Name="original_Username" Type="String" />
                        <asp:Parameter Name="original_Firstname" Type="String" />
                        <asp:Parameter Name="original_Lastname" Type="String" />
                        <asp:Parameter Name="original_Password" Type="String" />
                        <asp:Parameter Name="original_RePassword" Type="String" />
                        <asp:Parameter Name="original_Email" Type="String" />
                    </UpdateParameters>
                </asp:SqlDataSource>
                &nbsp;</p>

        </asp:Content>

