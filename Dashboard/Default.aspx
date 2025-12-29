<%@ Page Language="VB" AutoEventWireup="true" MasterPageFile="~/Site.master" CodeBehind="Default.aspx.vb" Inherits="Dashboard.Default" %>

<asp:Content runat="server" ContentPlaceHolderID="head">
    <%--    <script type="text/javascript" src="Content/dashboard.js" defer></script>--%>

    <style>
        .panel-body .btn:not(.btn-block) {
            width: 120px;
            margin-bottom: 10px;
        }
    </style>
    <style>
        .text-center {
            text-align: center;
        }


        .btn {
            display: inline-block;
            padding: 20px 20px;
            margin-bottom: 0;
            font-size: 14px;
            font-weight: 400;
            line-height: 1.42857143;
            text-align: center;
            white-space: nowrap;
            vertical-align: middle;
            -ms-touch-action: manipulation;
            touch-action: manipulation;
            cursor: pointer;
            -webkit-user-select: none;
            -moz-user-select: none;
            -ms-user-select: none;
            user-select: none;
            background-image: none;
            border: 1px solid transparent;
            border-radius: 4px;
        }



        .center {
            display: block;
            margin-left: auto;
            margin-right: auto;
            width: 50%;
        }

        /*  SECTIONS  */
        .section {
            clear: both;
            padding: 0px;
            margin: 0px;
        }

        /*  COLUMN SETUP  */
        .col {
            display: block;
            float: left;
            margin: 1% 0 1% 1.6%;
        }

            .col:first-child {
                margin-left: 0;
            }

        /*  GROUPING  */
        .group:before,
        .group:after {
            content: "";
            display: table;
        }

        .group:after {
            clear: both;
        }

        .group {
            zoom: 1; /* For IE 6/7 */
        }
        /*  GRID OF TWO  */
        .span_2_of_2 {
            width: 100%;
        }

        .span_1_of_2 {
            width: 49.2%;
        }

        /*  GO FULL WIDTH AT LESS THAN 480 PIXELS */

        @media only screen and (max-width: 480px) {
            .col {
                margin: 1% 0 1% 0%;
            }
        }

        @media only screen and (max-width: 480px) {
            .span_2_of_2, .span_1_of_2 {
                width: 100%;
            }
        }

        body, form {
            padding: 0;
            margin: 0;
            overflow: hidden;
            min-height: 200px;
            min-width: 360px;
        }

        .grid {
            margin: 0 auto;
        }

        .butdfton {
            border: none;
            color: white;
            padding: 6px 12px;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            font-size: 16px;
            margin: 4px 2px;
            cursor: pointer;
            transition-duration: 0.4s;
        }
    </style>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="mainContent">
    <div class="container-fluid">
        <div class="row">
            <p class="col-12 demo-content-title"><%=nombre %></p>
        </div>
        <dx:BootstrapGridView  expand  ID="cleintedatos" runat="server" DataSourceID="SqlDataSource1" CssClasses-Control="grid" KeyFieldName="correo" AutoGenerateColumns="False">
            <%--            <Settings VerticalScrollBarMode="Visible"  />--%>
            <SettingsAdaptivity AdaptivityMode="HideDataCells" AllowOnlyOneAdaptiveDetailExpanded="true"
                AllowHideDataCellsByColumnMinWidth="true">
            </SettingsAdaptivity>
            <SettingsBehavior AllowEllipsisInText="true" />
            <CssClasses Table="grid" />
            <%--            <SettingsEditing Mode="EditForm"></SettingsEditing>--%>
            <Settings ShowPreview="true" />
             <SettingsPager PageSize="5" />
            <Templates>
                <PreviewRow>
                    <div class="media">
                        <div class="media-left">
                            <dx:ASPxImage runat="server" Width="95px" ImageUrl='<%# Eval("foto") %>'></dx:ASPxImage>

                        </div>
                        <div class="media-body  container text-center">
                            <asp:Literal runat="server" Text="texto"></asp:Literal>
                        </div>

                        <div class=" small">
                            <div class="btn-group-vertical">

                                <dx:BootstrapButton CausesValidation="False" PostBackUrl="perfil.aspx" CssClasses-Control="butdfton" runat="server" Text="Perfil">
                                    <SettingsBootstrap RenderOption="Warning" />

                                </dx:BootstrapButton>


                                <dx:BootstrapButton CausesValidation="False" CssClasses-Control="butdfton" runat="server" Text="Salir">
                                    <SettingsBootstrap RenderOption="Danger" />
                                    <ClientSideEvents Click="function(s, e) {
 
{
$.ajax({
url: '/logout',
cache: false,
 success: function(msg) 
{
window.location.href = window.location;
}, 
error: function () 
{ 
alert('Logout failed');
}
});
}

}" />
                                </dx:BootstrapButton>
                            </div>
                        </div>
                    </div>
                </PreviewRow>
            </Templates>

            <%--      <SettingsPopup>
                <HeaderFilter MinHeight="140px"></HeaderFilter>
            </SettingsPopup>--%>
            <Columns>
                <dx:BootstrapGridViewTextColumn FieldName="correo" ReadOnly="True" VisibleIndex="0">
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn FieldName="personal" Caption ="Nombre" VisibleIndex="1">
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewDateColumn Visible="false" FieldName="cumple" VisibleIndex="2">
                </dx:BootstrapGridViewDateColumn>
                <dx:BootstrapGridViewTextColumn Visible="false" FieldName="estado" VisibleIndex="3">
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn FieldName="SEMANA" Caption="Semana" VisibleIndex="4">
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn Visible="false" FieldName="privilegios" VisibleIndex="5">
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn FieldName="celular" VisibleIndex="6">
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn FieldName="grupo" VisibleIndex="7">
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn FieldName="nivel" VisibleIndex="8">
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn Visible="false" FieldName="foto" VisibleIndex="9">
                </dx:BootstrapGridViewTextColumn>
            </Columns>
        </dx:BootstrapGridView>


        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:default %>" SelectCommand="sp_Consulta_Usuario_datos" SelectCommandType="StoredProcedure">
            <SelectParameters>
                <asp:SessionParameter Name="CORREO" SessionField="valor" Type="String" />
            </SelectParameters>
        </asp:SqlDataSource>

        <div class="row mb-4">
            <div class="col-12">

                <br />

                <div class="card">
                    <div class="card-header">
                        Control semanal de Ejercicios.

                    </div>
                    <div class="card-body">

                        <div class=" text-center">

                            <div class="panel panel-primary">

                                <div class="panel-body">
                                    <div class="row">
                                        <div class="col-12 ">
                                            <dx:BootstrapButton ID="Lunes" CssClasses-Control="btn btn-primary btn-lg" runat="server" OnClick="diaLunes" ToolTip="1" name="Lunes" CausesValidation="false" Text="Lunes">
                                                <Badge IconCssClass="fa fa-dreidel" />
                                                <SettingsBootstrap RenderOption="Warning" />
                                            </dx:BootstrapButton>

             
                                            <dx:BootstrapButton ID="Martes" CssClasses-Control="btn btn-primary btn-lg" runat="server" OnClick="diaMartes" ToolTip="2" name="Martes" CausesValidation="false" Text="Martes">
                                                <Badge IconCssClass="fa fa-dreidel" />
                                                <SettingsBootstrap RenderOption="Warning" />
                                            </dx:BootstrapButton>

                                            <dx:BootstrapButton ID="Miercoles" CssClasses-Control="btn btn-primary btn-lg" runat="server" OnClick="diaMiercoles" ToolTip="3" name="Miercoles" CausesValidation="false" Text="Miercoles">
                                                <Badge IconCssClass="fa fa-dreidel" />
                                                <SettingsBootstrap RenderOption="Warning" />
                                            </dx:BootstrapButton>

                                        </div>
                                        <div class="col-12">
                                            <dx:BootstrapButton ID="Jueves" CssClasses-Control="btn btn-primary btn-lg" runat="server" OnClick="diaJueves" ToolTip="4" name="Jueves" CausesValidation="false" Text="Jueves">
                                                <Badge IconCssClass="fa fa-dreidel" />
                                                <SettingsBootstrap RenderOption="Warning" />
                                            </dx:BootstrapButton>
                                              <dx:BootstrapButton ID="Viernes" CssClasses-Control="btn btn-primary btn-lg" runat="server" OnClick="diaViernes" ToolTip="5" name="Viernes" CausesValidation="false" Text="Viernes">
                                                <Badge IconCssClass="fa fa-dreidel" />
                                                <SettingsBootstrap RenderOption="Warning" />
                                            </dx:BootstrapButton>
                                              <dx:BootstrapButton ID="Sabado" CssClasses-Control="btn btn-primary btn-lg" runat="server" OnClick="diaSabado" ToolTip="6" name="Sabado" CausesValidation="false" Text="Sabado">
                                                <Badge IconCssClass="fa fa-dreidel" />
                                                <SettingsBootstrap RenderOption="Warning" />
                                            </dx:BootstrapButton>

                                        </div>
                                    </div>

                                </div>

                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>
</asp:Content>
