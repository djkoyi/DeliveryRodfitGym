<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.master" CodeBehind="editTerminos.aspx.vb" Inherits="Dashboard.editTerminos" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .centerText input {
            text-align: center;
        }
        /* Styles for wrapping the search box */

        .main {
            width: 50%;
            margin: 50px auto;
        }

        /* Bootstrap 4 text input with search icon */

        .has-search .form-control {
            padding-left: 2.375rem;
        }

        .has-search .form-control-feedback {
            position: absolute;
            z-index: 2;
            display: block;
            width: 2.375rem;
            height: 2.375rem;
            line-height: 2.375rem;
            text-align: center;
            pointer-events: none;
            color: #aaa;
        }

        .bttn-circle.bttn-xl {
            width: 70px;
            height: 70px;
            padding: 10px 16px;
            border-radius: 35px;
            font-size: 24px;
            line-height: 1.33;
        }

        .bttn-circle {
            width: 30px;
            height: 30px;
            padding: 6px 0px;
            border-radius: 15px;
            text-align: center;
            font-size: 12px;
            line-height: 1.42857;
        }
    </style>
    <style type="text/css">
        .phone {
            color: #9C0006;
            font-style: italic;
        }

        .owner {
            color: #006100;
            background-color: #C6EFCE;
            font-weight: bold;
        }

        .asignados {
            color: #006100;
            background-color: #ff0000;
            font-weight: bold;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="mainContent" runat="server">

    <div class="container">
        <br />
        <div class="main">
            <div class="input-group">
                <dx:BootstrapTextBox ID="txtbuscar" NullText="ID DE RUTINA" runat="server"></dx:BootstrapTextBox>
                <div class="input-group-append ">
                    <dx:BootstrapButton runat="server" ID="btnBuscar" OnClick="btnBuscar_Click" CausesValidation="False"
                        AutoPostBack="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                        <CssClasses Icon="fa fa-search" />
                        <SettingsBootstrap RenderOption="Secondary" Sizing="Normal" />
                    </dx:BootstrapButton>
                </div>
            </div>
        </div>
        <div class="text-left"></div>
        <dx:BootstrapFormLayout ID="BootstrapFormLayout2" runat="server" LayoutType="Vertical" AlignItemCaptionsInAllGroups="True">
            <SettingsItemCaptions HorizontalAlign="Center" />
            <SettingsItemHelpTexts HorizontalAlign="Center" />
            <SettingsItems HorizontalAlign="Center" />
            <Items>
                <dx:BootstrapLayoutGroup ColCount="12" Caption="Herramientas">
                    <Items>
                        <dx:BootstrapLayoutItem Caption="Guardar/ Editar" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapButton runat="server" CausesValidation="False" AutoPostBack="false" ID="btnSave" OnClick="btnSave_Click" UseSubmitBehavior="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                                        <CssClasses Icon="fa fa-edit" />
                                        <SettingsBootstrap RenderOption="Warning" Sizing="Large" />
                                        <ClientSideEvents Click="function(s, e) { e.processOnServer = ASPxClientEdit.ValidateGroup('Validation'); }" />
                                    </dx:BootstrapButton>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>

                        <dx:BootstrapLayoutItem Caption="Eliminar" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapButton runat="server" CausesValidation="False" AutoPostBack="false" ID="btndelete" OnClick="btndelete_Click" UseSubmitBehavior="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                                        <CssClasses Icon="fa fa-edit" />
                                        <SettingsBootstrap RenderOption="Danger" Sizing="Large" />
                                    </dx:BootstrapButton>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                    </Items>
                </dx:BootstrapLayoutGroup>
            </Items>
        </dx:BootstrapFormLayout>


        <dx:BootstrapFormLayout ID="BootstrapFormLayout1" runat="server" LayoutType="Vertical" AlignItemCaptionsInAllGroups="True">
            <SettingsItemCaptions HorizontalAlign="Center" />
            <SettingsItemHelpTexts HorizontalAlign="Center" />
            <SettingsItems HorizontalAlign="Center" />
            <Items>
                <dx:BootstrapLayoutGroup ColCount="12" Caption="Registro">
                    <Items>
                        <dx:BootstrapLayoutItem Caption="Codigo" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox ID="idnotapop" NullText="CODIGO" runat="server">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Nombre del termino" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox ID="txtTermino" NullText="Nombre del termino" runat="server">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Definicion" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox ID="txtDefinicion" NullText="Definicion" runat="server">
                         <%--               <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>--%>
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                    </Items>
                </dx:BootstrapLayoutGroup>
            </Items>
        </dx:BootstrapFormLayout>
        <br />


    </div>

</asp:Content>
