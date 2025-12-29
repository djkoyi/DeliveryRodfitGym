<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="alert.aspx.vb" Inherits="Dashboard.alert" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>aviso</title>
    <style type="text/css">
        /*body {
               background-image: url("../images/.jpg");
                background-color: white;
                background-attachment: scroll;
                background-repeat: no-repeat;
                background-position: center;
                background-size: cover;
                line-height: 5px;
            }*/

        .display-1 {
            text-align: center;
            color: #e1b7b7;
        }

            .display-1 .fa {
                animation: fa-spin 5s infinite linear;
            }

        .display-3 {
            text-align: center;
            color: #df726a;
        }

        .lower-case {
            text-align: center;
        }
    </style>
    <link href="Content/animate.css" rel="stylesheet" />
    <link id="themeLink" runat="server" rel="stylesheet"
        href="Content/light/bootstrap.min.css"
        data-theme-dark-url="Content/dark/bootstrap.min.css"
        data-theme-light-url="Content/light/bootstrap.min.css" />
    <link runat="server" href="https://www.rodfitgym.com/bootstrap/bootstrap.min.css" rel="stylesheet" />
    <link runat="server" href="https://www.rodfitgym.com/bootstrap/demo-icons.css" rel="stylesheet" />
    <%--    <link runat="server" href="~/Content/common.css" rel="stylesheet" />--%>
    <link href="https://www.rodfitgym.com/bootstrap/floating-labels.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div class="container">
                <!---- for body container ---->
                <div class="">
                    <br />
                    <h1 class="display-1"><i class="fa  fa-spin fa-cog fa-3x"></i></h1>
                    <h1 class="display-3">ERROR</h1>
                    <p class="lower-case">Lo sentimos, Pero no posee Acceso al aplicativo.</p>
                    <p class="lower-case">De existir un error comunicar a los Administradores del Sistema.</p>
                    <input id="Button1" class=" form-control text-center" onclick="window.location.href = '/'" type="button" value="Regresar" />
                    <p runat ="server" id="correo" class="lower-case"></p>

                </div>
            </div>
        </div>
    </form>
</body>
</html>
