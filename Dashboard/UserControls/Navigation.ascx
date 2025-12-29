<%@ Control Language="VB" AutoEventWireup="true" CodeBehind="Navigation.ascx.vb" Inherits="Dashboard.Navigation" %>
<%--  <script src="http://ajax.googleapis.com/ajax/libs/jquery/1.9.1/jquery.js"></script>--%>
<link href="https://cdnjs.cloudflare.com/ajax/libs/malihu-custom-scrollbar-plugin/3.1.5/jquery.mCustomScrollbar.css" rel="stylesheet">
<script src="https://cdnjs.cloudflare.com/ajax/libs/malihu-custom-scrollbar-plugin/3.1.5/jquery.mCustomScrollbar.min.js"></script>

<style type="text/css">
    .my-scroll {
        border: 1px solid #e1e1e1;
        height: 95%;
        width: 95%;
        overflow-y: auto;
    }
</style>
<script>
    (function ($) {
        $(window).on("load", function () {
            $(".my-scroll").mCustomScrollbar({ theme: "dark-3" });
        });
    })(jQuery);
</script>
<div class="my-scroll">
    <dx:BootstrapTreeView ID="menu" ClientInstanceName="menu" runat="server">
        <CssClasses
            IconExpandNode="demo-icon demo-icon-col m-0"
            IconCollapseNode="demo-icon demo-icon-ex m-0"
            NodeList="demo-treeview-nodes m-0" Node="demo-treeview-node" Control="demo-treeview" />
        <Nodes>
            <dx:BootstrapTreeViewNode Text="Principal" NavigateUrl="~/Default.aspx"></dx:BootstrapTreeViewNode>
            <dx:BootstrapTreeViewNode Text="Objetivos" NavigateUrl="~/objetivos.aspx"></dx:BootstrapTreeViewNode>
            <dx:BootstrapTreeViewNode Text="Datos" Expanded="true">
                <Nodes>
                    <dx:BootstrapTreeViewNode Text="Definición de Términos" NavigateUrl="~/terminos.aspx"></dx:BootstrapTreeViewNode>
                    <dx:BootstrapTreeViewNode Text="Definición de Movimiento" NavigateUrl="~/movimiento.aspx"></dx:BootstrapTreeViewNode>
                </Nodes>
            </dx:BootstrapTreeViewNode>
            <dx:BootstrapTreeViewNode Text="Herramientas" NavigateUrl="~/Metodos.aspx"></dx:BootstrapTreeViewNode>
            <dx:BootstrapTreeViewNode Text="Administración" Name="admin" Expanded="true">

                <Nodes>
                    <dx:BootstrapTreeViewNode Text="BD Ejercicios" NavigateUrl="~/bdejercicios.aspx"></dx:BootstrapTreeViewNode>

                    <dx:BootstrapTreeViewNode Text="Control de Rutinas" Expanded="true">

                        <Nodes>

                            <dx:BootstrapTreeViewNode Text="Registrar Rutina" NavigateUrl="~/Rutinas.aspx"></dx:BootstrapTreeViewNode>
                            <dx:BootstrapTreeViewNode Text="Asignación de Rutinas" NavigateUrl="~/control.aspx"></dx:BootstrapTreeViewNode>
                            <dx:BootstrapTreeViewNode Text="Rutinas a Clientes" NavigateUrl="~/asignacion.aspx"></dx:BootstrapTreeViewNode>

                        </Nodes>
                    </dx:BootstrapTreeViewNode>
                    <dx:BootstrapTreeViewNode Text="Control Avanzado" Expanded="true">

                        <Nodes>
                            <dx:BootstrapTreeViewNode Text="Clonado de Rutina" NavigateUrl="~/clonador.aspx"></dx:BootstrapTreeViewNode>
                            <dx:BootstrapTreeViewNode Text="Control avanzado de rutinas" NavigateUrl="~/copysite.aspx"></dx:BootstrapTreeViewNode>
                        </Nodes>
                    </dx:BootstrapTreeViewNode>
                    <dx:BootstrapTreeViewNode Text="Control Usuarios" Expanded="true">

                        <Nodes>

                            <dx:BootstrapTreeViewNode Text="Control de Usuarios" NavigateUrl="~/user.aspx"></dx:BootstrapTreeViewNode>

                        </Nodes>
                    </dx:BootstrapTreeViewNode>

                </Nodes>
            </dx:BootstrapTreeViewNode>

        </Nodes>



    </dx:BootstrapTreeView>
</div>
