<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="login.aspx.vb" Inherits="Dashboard.login" %>


<!DOCTYPE html>

<html class="h-100 theme-light demo-loading-process">
<head runat="server">

    <title>DELIVERY</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link id="themeLink" runat="server" rel="stylesheet"
        href="Content/light/bootstrap.min.css"
        data-theme-dark-url="Content/dark/bootstrap.min.css"
        data-theme-light-url="Content/light/bootstrap.min.css" />
        <link runat="server" href="https://www.rodfitgym.com/bootstrap/bootstrap.min.css" rel="stylesheet" />
    <link runat="server" href="https://www.rodfitgym.com/bootstrap/demo-icons.css" rel="stylesheet" />
<%--    <link runat="server" href="~/Content/common.css" rel="stylesheet" />--%>
    <link href="https://www.rodfitgym.com/bootstrap/floating-labels.css" rel="stylesheet" />
    <style>
        .form-signin {
            width: 100%;
            max-width: 420px;
            padding: 15px;
            margin: 0 auto;
        }
    </style>
</head>
<body class="gray-bg">
    <form id="form1" runat="server" class="form-signin">
        <br />
        <img class=" card-img-top" src="https://www.rodfitgym.com/wp-content/uploads/2020/08/logo-.png" />
        <br />
        <br />
        <br />
        <asp:Login ID="Login1" runat="server" class="form-signin text-center"
            OnAuthenticate="Login1_Authenticate">
            <LayoutTemplate>



                <div class="form-group">
                    <asp:TextBox ID="UserName" runat="server" TextMode="Email" placeholder="Correo" required="" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="form-group">
                    <asp:TextBox ID="Password" type="password" runat="server" placeholder="Contraseña" required="" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="checkbox mb-3">
                    <asp:CheckBox ID="RememberMe" runat="server" Text="Recordármelo la próxima vez." />
                    <p style="color: Red">
                        <asp:Literal ID="FailureText" runat="server" EnableViewState="False"></asp:Literal>
                    </p>
                </div>
                <asp:Button ID="LoginButton" runat="server" CommandName="Login" Text="Inicio de sesión" ValidationGroup="Login1" class="btn btn-lg btn-primary btn-block" />

            </LayoutTemplate>

        </asp:Login>


        <div class=" ">
            <div class=" text-center">

                <strong>Copyright &copy;  <%: DateTime.Now.Year %></strong>, All rights reserved
                       
                        <dx:BootstrapHyperLink NavigateUrl="https://www.rodfitgym.com/" ID="BootstrapHyperLink2" runat="server" Target="_blank" Text="RodFitGym"></dx:BootstrapHyperLink>

                |  
                        <dx:BootstrapHyperLink NavigateUrl="http://haztechnology.net/" ID="BootstrapHyperLink1" runat="server" Target="_blank" Text="Web Design HazTechNology"></dx:BootstrapHyperLink>
            </div>
        </div>

        <!-- Mainly scripts -->




    </form>
</body>

</html>
