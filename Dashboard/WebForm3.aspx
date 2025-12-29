<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="WebForm3.aspx.vb" Inherits="Dashboard.WebForm3" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
</head>
<body>
    <div>
        <table align="center">
            <tr>
                <td align="center" colspan="2">
                    <h3>Email From ASP.NET(vb)</h3>
            </tr>
            <form id="MailForm" method="post" runat="server" target="_blank">
                <tr>
                    <td>
                        <asp:Label ID="Label1" runat="server">From Email Address:   
                        </asp:Label>

                        <td>
                            <asp:TextBox ID="txtFrom" runat="server"></asp:TextBox>
                </tr>


                <tr>
                    <td>
                        <asp:Label ID="lblPass" runat="server">Email Password:   
                        </asp:Label>

                        <td>
                            <asp:TextBox ID="txtPass" runat="server" TextMode="Password"></asp:TextBox>
                </tr>


                <tr>
                    <td>
                        <asp:Label ID="EmailServer" runat="server">Email Server:  
                        </asp:Label>

                        <td>
                            <asp:TextBox ID="txtMailServer" runat="server"></asp:TextBox>
                            <td><font color="blue">[For Example :: Mail.YourDomain.com] </font>
                                <font color="red">(make sure your domain resolves to our mail server.) </font>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server">Recipient Email Address: 

                        </asp:Label>
                        <td>
                            <asp:TextBox ID="txtTo" runat="server"></asp:TextBox>
                </tr>
                <tr>
                    <td align="center">
                        <asp:Button ID="btnSend" runat="server"  Text="Send" />
                </tr>
                <tr>
                    <td colspan="2">
                        <asp:Label ID="lblStatus" runat="server" ForeColor="Green" Font-Size="15" Bold="true"> 
                        </asp:Label>
            </form>
    </div>
</body>
</html>
