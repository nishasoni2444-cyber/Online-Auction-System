<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="forgetpassword.aspx.cs" Inherits="online_auction_system.forgetpassword" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
 
    <style type="text/css">
        .style1
        {
            text-align: center;
        }
    </style>
 
</head>
<body style="height: 556px">
    <form id="form1" runat="server">
    <div class="style1">

  
                        <strong>
                        <br />
                        <br />
                        <br />
                        <br />
                        <asp:Panel ID="Panel1" runat="server" Height="309px" 
                            style="text-align: left; margin-left: 237px" Width="1420px">
                            <br />
                            New Password<br />
                            <br />
                            Email&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; :&nbsp;&nbsp;
                            <asp:TextBox ID="TextBox1" runat="server" Height="38px" Width="333px"></asp:TextBox>
                            <br />
                            <br />
                            <asp:Button ID="Button1" runat="server" Height="36px" onclick="Button1_Click" 
                                Text="submit" Width="89px" />
                            <br />
                            <asp:Label ID="lblmsg" runat="server" Text="Label"></asp:Label>
                        </asp:Panel>
                        <br />
                        <br />
                        <br />
                        <br />
                        <br />
                        <br />
                        <br />
                        <br />
                        <br />
                        <br />
                        <br />
                        <br />
                        <br />
                        <br />
                        </strong>  
                        

 
    </div>
    </form>
</body>
</html>
