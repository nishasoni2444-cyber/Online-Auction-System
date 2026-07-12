<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="productadd.aspx.cs" Inherits="Online_Auction_System.productadd" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type ="text/css">
body 
{
    font-family:'Helvetica Neue',Arial,sans-serif;
        margin:0;
       backgrond-color:#eaeef1;
     }
     
        table 
        {
            border-collapse:collapse;
           margin:20px auto;
           border-radus:8px;
           width:100%;
           max-width:900px;
           background:#ffffff;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }
 th 
 {
     padding:10px;
     border-bottom:1px solid #ddd;
 }
 td 
 {
     padding:10px;
     border-bottom:1px solid #ddd;
 }
  td:last-child 
 {
     border-btoom:none;
 }
 input[type="submit"] ,button
{
    background-color : #28a745;
    color:White;
    border:none;
    padding:12px 20px;
    border-radius:5px;
    cursor:pointer;
    transition:background-color:#0056b3;
}
botton:hover,
input[type="submit"]:hover 
{
    background-color:#0056B3;
} 
#fileProductImage
{
    height:40px;
    width:100%;
    border:1px solid #ccc;
    border-radius:4px;
    padding:10px;
}
.style1
{
   width:100%;
   height:40px;
   text-align:center;
   font-weight:bold;
 
}
.style2
{
   height:10px;
   margin-left:140px;
}
#area 
{
    height:100px;
    width:100%;
    border:1px solid #ccc;
    border-radius:4px;
    padding:10px;
}


 </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="home" runat="server">
    <p class="style1">
              &nbsp;
               <table>
               <tr> <th colspan="2" style="background-color:#265073; color: #FFFFFF;">Product Management</th></tr>
                <tr><td>

                    <label for="proid">Product ID&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; :&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </label>
                    <asp:TextBox ID="proid" runat="server" ReadOnly="True" CssClass="style1" 
                        CausesValidation="true" ontextchanged="proid_TextChanged"></asp:TextBox>
                    </td></tr>
              
                    <tr><td>
                      <label for="proname">Product Name&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </label>
                        :&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:TextBox ID="proname" runat="server" CssClass="style1" 
                            ontextchanged="proname_TextChanged" ></asp:TextBox>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                            ErrorMessage="product name can only contain letters and spaces." 
                            ControlToValidate="proname" ForeColor="Red" 
                            ValidationExpression="^[A-Za-z\s]+$"></asp:RegularExpressionValidator>
                        &nbsp;</td></tr>
                        <tr><td>
                          <label for="catid">
                            Category ID&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; :&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            </label><asp:DropDownList 
                                ID="catid" runat="server" CssClass="style1"  DataSourceID="SqlDataSource2" 
         DataTextField="CategoryID" DataValueField="CategoryID" 
                                onselectedindexchanged="catid_SelectedIndexChanged">
                            <asp:ListItem>Select CaregoryID</asp:ListItem>
                           </asp:DropDownList>
                        &nbsp;
                     
                        </td></tr>

 <tr><td> 
   <label for="DropDownList1">Category Type:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;</label>
                        <asp:DropDownList ID="DropDownList2" runat="server" 
         CssClass="style1" DataSourceID="SqlDataSource1" 
         DataTextField="Categorytype" DataValueField="Categorytype">
                            <asp:ListItem>Select Category</asp:ListItem>
                            </asp:DropDownList>
                        <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
         ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
         SelectCommand="SELECT [CategoryID] FROM [CategoryType]" 
         onselecting="SqlDataSource2_Selecting">
     </asp:SqlDataSource>
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
         ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
         SelectCommand="SELECT [Categorytype] FROM [Categorytype]"></asp:SqlDataSource>
                        </td></tr>
 <tr><td>  <label for="area">Description:</label>
     <asp:TextBox ID="area" runat="server" TextMode="MultiLine"  CssClass="style1"></asp:TextBox>
     &nbsp;</td></tr>
                         <tr><td> <label for="FileUpload1">Product Image: 
                           </label>
                             <asp:FileUpload ID="FileUpload1" runat="server"  CssClass="style1" />
                             </td></tr>
                             <tr><td > <label for="starttime"> 
                                 Auction Starting Time:</label>
                                 <asp:TextBox ID="stime" runat="server" TextMode="DateTimeLocal"  CssClass="style1"></asp:TextBox>
                             <br />
                                 </td></tr>

                                  <tr><td><label for="endtime"> Auction Ending Time:</label>
                                 <asp:TextBox ID="etime" runat="server"  CssClass="style1" TextMode="DateTimeLocal"></asp:TextBox>

                                 <br />
                                </td></tr>

                                     <tr><td><label for="start"> Starting Price:</label>
                                         <asp:TextBox ID="sprice" runat="server"  CssClass="style1" ></asp:TextBox>
                                         <br />
                                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<br /><br />
                         </td></tr>
                     <tr><td class="style2">&nbsp;   &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                         <asp:Button ID="Button1" runat="server" Height="47px" 
                             Text="Create Auction" Width="141px" style="text-align: center" backcolor="#265073" 
                             onclick="Button1_Click" Font-Bold="True" />
                         &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                         <asp:Button ID="Button2" runat="server" Height="47px" Text="Reset" 
                             Width="141px" Font-Bold="True" BackColor="#265073" 
                             onclick="Button2_Click" />
                         <br />
                         <br />

    <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="False" 
        DataKeyNames="ProductID" CssClass="product-table">
        
        <Columns>
            <asp:BoundField DataField="ProductID" HeaderText="ID" ReadOnly="True" />

            <asp:TemplateField HeaderText="Product Name">
                <ItemTemplate>
                    <asp:Label ID="lblProductName" runat="server" Text='<%# Eval("ProductName") %>'></asp:Label>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtProductName" runat="server" Text='<%# Eval("ProductName") %>'></asp:TextBox>
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Category ID">
                <ItemTemplate>
                    <asp:Label ID="lblCategoryID" runat="server" Text='<%# Eval("CategoryID") %>'></asp:Label>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtCategoryID" runat="server" Text='<%# Eval("CategoryID") %>'></asp:TextBox>
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Category Type">
                <ItemTemplate>
                    <asp:Label ID="lblCategoryType" runat="server" Text='<%# Eval("CategoryType") %>'></asp:Label>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtCategoryType" runat="server" Text='<%# Eval("CategoryType") %>'></asp:TextBox>
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Description">
                <ItemTemplate>
                    <asp:Label ID="lblDescription" runat="server" Text='<%# Eval("Description") %>'></asp:Label>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtDescription" runat="server" Text='<%# Eval("Description") %>'></asp:TextBox>
                </EditItemTemplate>
            </asp:TemplateField>



            <asp:TemplateField HeaderText="Auction Start Time">
                <ItemTemplate>
                    <asp:Label ID="lblAuctionStartTime" runat="server" Text='<%# Eval("AuctionStartTime", "{0:yyyy-MM-dd HH:mm}") %>'></asp:Label>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtAuctionStartTime" runat="server" Text='<%# Eval("AuctionStartTime", "{0:yyyy-MM-dd HH:mm}") %>'></asp:TextBox>
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Auction End Time">
                <ItemTemplate>
                    <asp:Label ID="lblAuctionEndTime" runat="server" Text='<%# Eval("AuctionEndTime", "{0:yyyy-MM-dd HH:mm}") %>'></asp:Label>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtAuctionEndTime" runat="server" Text='<%# Eval("AuctionEndTime", "{0:yyyy-MM-dd HH:mm}") %>'></asp:TextBox>
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Starting Price">
                <ItemTemplate>
                    <asp:Label ID="lblStartingPrice" runat="server" Text='<%# Eval("StartingPrice") %>'></asp:Label>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtStartingPrice" runat="server" Text='<%# Eval("StartingPrice") %>'></asp:TextBox>
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
        </Columns>
    </asp:GridView>

                         <br />
                         </td></tr>
                </table>
              
            </asp:Content>
<asp:Content ID="Content4" runat="server" 
    contentplaceholderid="ContentPlaceHolder1">
       <div class="main" >
       <div class="logo-title" >
           <asp:ImageButton ID="ImageButton1" runat="server" Height="66px" 
               ImageUrl="~/uploads/1.jpeg" />
           <asp:Label ID="Label1" runat="server" Text="Online Auction System" Font-Bold="True" Font-Names="Comic Sans MS" ForeColor="White"></asp:Label>
           
    <br />
         
              <asp:Menu ID="Menu1" runat="server" Orientation="Horizontal" StaticSubMenuIndent="10px"
          ForeColor="White" DynamicHorizontalOffset="2" Font-Bold="true" 
               Font-Names="Comic Sans MS" Font-Size="Medium" 
               onmenuitemclick="Menu1_MenuItemClick">
           <DynamicHoverStyle BackColor="#284E98" ForeColor="White" />
             <DynamicMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px" />
             <DynamicMenuStyle BackColor="#B5C7DE" />
             <DynamicSelectedStyle BackColor="#507CD1"/>
          
               <Items>
                 <asp:MenuItem Text="DashBoard" Value="DashBoard" NavigateUrl="~/Seller.aspx"></asp:MenuItem>
                 <asp:MenuItem Text="Add Category" Value="Add Category" 
                       NavigateUrl="~/categoryadd.aspx"></asp:MenuItem>
                 <asp:MenuItem Text="Add Product" Value="Add Product" 
                       NavigateUrl="~/productadd.aspx"></asp:MenuItem>
                 <asp:MenuItem NavigateUrl="~/viewproduct.aspx" Text="View Product" 
                       Value="View Product">
                 </asp:MenuItem>
                 <asp:MenuItem NavigateUrl="~/viewbids.aspx" Text="View Bids" Value="View Bids">
                 </asp:MenuItem>
                   <asp:MenuItem NavigateUrl="~/loginn.aspx" Text="Log out" Value="Log out">
                   </asp:MenuItem>
             </Items>
            
            <StaticHoverStyle BackColor="#333333" ForeColor="White"  BorderColor="#999999" />
            <StaticMenuItemStyle HorizontalPadding ="5px" VerticalPadding="2px" />
                  <StaticSelectedStyle BackColor="#070CD1" />
            </asp:Menu>
       </div>
     
         </div>
    </asp:Content>

