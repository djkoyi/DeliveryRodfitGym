<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.master" CodeBehind="user.aspx.vb" Inherits="Dashboard.user" %>

<%@ Register Assembly="DevExpress.XtraReports.v22.2.Web.WebForms, Version=22.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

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
    <script type="text/javascript">
        function ShowLoginWindow() {
            modald.Show();
        }
        function ShowuserWindow() {
            resetuser.Show();
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="mainContent" runat="server">
    <%--    <link href="Content/font-awesome/css/all.css" rel="stylesheet" />
    <script src="Content/font-awesome/js/all.js"></script>--%>
    <div class="container">
        <br />
        <div class="main">
            <!-- Another variation with a button -->
            <div class="input-group">
                <%--               <input type="text" class="form-control" placeholder="Search this blog">
                <input type="text" class="form-control" placeholder="Search this blog">
                --%>
                <%--                <dx:BootstrapTextBox ID="txtbuscarcorreo" AutoPostBack="false"  NullText="Correo Electronico" runat="server"></dx:BootstrapTextBox>--%>



                <dx:ASPxComboBox ID="txtbuscarcorreo" Width="285" Theme="iOS" runat="server" DataSourceID="SqlDataSource2" ValueField="correo"
                    ValueType="System.String" TextFormatString="{0}" EnableCallbackMode="true" CallbackPageSize="30" SelectedIndex="0">
                    <Columns>
                        <dx:ListBoxColumn FieldName="Nombre" Width="220" />
                        <dx:ListBoxColumn FieldName="Correo" Width="220" />
                        <dx:ListBoxColumn FieldName="Estado" Width="160" />

                        <%--                                            <dx:ListBoxColumn FieldName="grupo" />--%>
                    </Columns>
                    <%--         <ButtonStyle CssClass="form-control">
                                        </ButtonStyle>--%>
                </dx:ASPxComboBox>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:rodfitgymConnectionString %>" SelectCommand="sp_Consulta_USUARIO_SIN_ASIGNAR" SelectCommandType="StoredProcedure"></asp:SqlDataSource>



                <div class="input-group-append">
                    <dx:BootstrapButton runat="server" CausesValidation="False" UseSubmitBehavior="false" AutoPostBack="false" OnClick="buscar_Click" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                        <CssClasses Icon="fa fa-search" />
                        <SettingsBootstrap RenderOption="Secondary" Sizing="Normal" />
                    </dx:BootstrapButton>
                </div>
            </div>
        </div>
        <div class="text-left"></div>
        <button type="button" class="btn btn-info bttn-circle bttn-xl">
            <i class="fa fa-plus"></i>
        </button>
        <button type="button" class="btn btn-info bttn-circle bttn-xl" runat="server" id="youtubecut" onclick="entradaPOP1.Show();">
            <i class="fa fa-lamp"></i>
        </button>

        <dx:BootstrapFormLayout ID="BootstrapFormLayout2" runat="server" LayoutType="Vertical" AlignItemCaptionsInAllGroups="True">
            <SettingsItemCaptions HorizontalAlign="Center" />
            <SettingsItemHelpTexts HorizontalAlign="Center" />
            <SettingsItems HorizontalAlign="Center" />
            <Items>
                <dx:BootstrapLayoutGroup ColCount="12" Caption="Herramientas">
                    <Items>
                        <dx:BootstrapLayoutItem Caption="Guardar" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapButton runat="server" CausesValidation="False" ID="BtnSave" AutoPostBack="false" UseSubmitBehavior="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="" OnClick="guardar_Click">
                                        <CssClasses Icon="fa fa-save" />
                                        <SettingsBootstrap RenderOption="Success" Sizing="Large" />
                                        <ClientSideEvents Click="function(s, e) { e.processOnServer = ASPxClientEdit.ValidateGroup('Validation'); }" />

                                    </dx:BootstrapButton>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Editar" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapButton runat="server" CausesValidation="False" AutoPostBack="false" UseSubmitBehavior="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                                        <CssClasses Icon="fa fa-edit" />
                                        <SettingsBootstrap RenderOption="Warning" Sizing="Large" />
                                        <ClientSideEvents Click="function(s, e) { ShowLoginWindow(); }" />
                                    </dx:BootstrapButton>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Habilitar / Deshabilitar Usuario" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">

                                    <dx:BootstrapButton runat="server" CausesValidation="False" UseSubmitBehavior="false" AutoPostBack="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                                        <CssClasses Icon="fa fa-users" />
                                        <SettingsBootstrap RenderOption="Danger" Sizing="Large" />
                                        <ClientSideEvents Click="function(s, e) { ShowuserWindow(); }" />
                                    </dx:BootstrapButton>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                    </Items>
                </dx:BootstrapLayoutGroup>
            </Items>
        </dx:BootstrapFormLayout>

        <dx:BootstrapPopupControl ID="modald" runat="server" ClientInstanceName="modald" ShowFooter="true"
            PopupElementCssSelector="#info-popup-control" CloseAction="CloseButton"
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Width="500px">
            <HeaderTemplate>
                <h4 class="text-primary">
                    <span class="fa fa-info-circle"></span>Editar Perfil
                </h4>
            </HeaderTemplate>
            <FooterTemplate>
                <dx:BootstrapButton runat="server" Text="Restablecer contraseña" OnClick="restpass_Click" SettingsBootstrap-RenderOption="Primary" AutoPostBack="false" UseSubmitBehavior="false">
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="Datos Generales" OnClick="editar_Click" SettingsBootstrap-RenderOption="Primary" AutoPostBack="false" UseSubmitBehavior="false">
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="Cerrar" SettingsBootstrap-RenderOption="Warning" AutoPostBack="false" UseSubmitBehavior="false">
                    <ClientSideEvents Click="function(s, e) { modald.Hide(); }" />
                </dx:BootstrapButton>
            </FooterTemplate>
            <ContentCollection>
                <dx:ContentControl>
                    <p>Por favor Verifique la información antes de continuar.</p>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>

        <dx:BootstrapPopupControl ID="resetuser" runat="server" ClientInstanceName="resetuser" ShowFooter="true"
            PopupElementCssSelector="#info-popup-control" CloseAction="CloseButton"
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Width="500px">
            <HeaderTemplate>
                <h4 class="text-primary">
                    <span class="fa fa-info-circle"></span>Control de Acceso 
                </h4>
            </HeaderTemplate>
            <FooterTemplate>
                <dx:BootstrapButton runat="server" Text="Desactivar Usuario" SettingsBootstrap-RenderOption="Primary" OnClick="desactivar_Click" AutoPostBack="false" UseSubmitBehavior="false">
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="Activar Usuario" SettingsBootstrap-RenderOption="Primary" OnClick="activar_Click" AutoPostBack="false" UseSubmitBehavior="false">
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="Cerrar" SettingsBootstrap-RenderOption="Warning" AutoPostBack="false" UseSubmitBehavior="false">
                    <ClientSideEvents Click="function(s, e) { resetuser.Hide(); }" />
                </dx:BootstrapButton>
            </FooterTemplate>
            <ContentCollection>
                <dx:ContentControl>
                    <p>Por favor Verifique la información antes de continuar.</p>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>

        <dx:BootstrapFormLayout ID="BootstrapFormLayout1" runat="server" LayoutType="Vertical" AlignItemCaptionsInAllGroups="True">
            <SettingsItemCaptions HorizontalAlign="Center" />
            <SettingsItemHelpTexts HorizontalAlign="Center" />
            <SettingsItems HorizontalAlign="Center" />
            <Items>
                <dx:BootstrapLayoutGroup ColCount="12" Caption="Registro">
                    <Items>

                        <dx:BootstrapLayoutItem Caption="Nombre" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox runat="server" ID="txtNombre" required="" NullText="Nombre">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="Nombre es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Correo" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapButtonEdit ClearButton-DisplayMode="OnHover" ID="txtCorreo" NullText="E-mail..." runat="server">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="E-mail is required" />
                                            <RegularExpression ErrorText="Invalid e-mail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
                                        </ValidationSettings>
                                        <Buttons>
                                            <dx:BootstrapEditButton IconCssClass="fa fa-envelope" />
                                        </Buttons>
                                    </dx:BootstrapButtonEdit>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="contraseña" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox runat="server" Enabled="false" ID="txtpass" NullText="contraseña">
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>

                        <dx:BootstrapLayoutItem Caption="Fecha de nacimiento" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapDateEdit ID="txtcumple" runat="server">

                                        <ValidationSettings ValidationGroup="Validation" SetFocusOnError="true" ErrorText="Seleccione fecha de Nacimiento">
                                            <RequiredField IsRequired="true" ErrorText="" />
                                        </ValidationSettings>
                                    </dx:BootstrapDateEdit>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Privilegio" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapComboBox runat="server" ID="Cboxprivilegio" NullText="Privilegio">
                                        <ClearButton DisplayMode="OnHover" />
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="Privilegio es requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapComboBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Celular" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox NullText="Numero celular..." ID="txtcel" Text="+507" runat="server">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="Phone Number is required" />
                                            <RegularExpression ErrorText="Please input missing digits" />
                                        </ValidationSettings>
                                        <MaskSettings Mask="+0009999-9999" IncludeLiterals="None" />
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>


                        <dx:BootstrapLayoutItem Caption="Semana De Rutina" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">

                                    <dx:BootstrapComboBox runat="server" ID="CboxSemana" NullText=" ID - Semana">
                                        <ClearButton DisplayMode="OnHover" />
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="Asignar una semana" />
                                        </ValidationSettings>
                                    </dx:BootstrapComboBox>


                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Nivel" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapComboBox runat="server" ID="cbxnivel" NullText="Nivel">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapComboBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>


                        <dx:BootstrapLayoutItem Caption="Grupo" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapComboBox runat="server" ID="cbxgrupo" NullText="Grupo">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapComboBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption=" " ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Firma" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <asp:Label CssClass="badge badge-info" ID="IDfirma" runat="server" Text="Label"></asp:Label>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption=" " ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                    </Items>
                </dx:BootstrapLayoutGroup>
            </Items>
        </dx:BootstrapFormLayout>
        <br />
        <script>
            function onArrivalDateValidation(s, e) {
                var selectedDate = s.date;
                if (selectedDate == null || selectedDate == false)
                    return;
                var currentDate = new Date();
                if (currentDate.getFullYear() != selectedDate.getFullYear() || currentDate.getMonth() != selectedDate.getMonth())
                    e.isValid = false;
            }
        </script>

        <dx:ASPxPopupControl CssClass="  " ID="entradaPOP1" runat="server" Modal="true" HeaderText="Rutinas"
            PopupElementID="body" ClientInstanceName="entradaPOP1" CloseAction="CloseButton" PopupAction="None"
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" AllowDragging="True" Theme="iOS">
            <ContentCollection>
                <dx:PopupControlContentControl runat="server">
                    <%--                    <dx:BootstrapComboBox ID="diaSelect" ClientInstanceName="diaSelect" runat="server"></dx:BootstrapComboBox>--%>

                    <dx:BootstrapGridView ID="BootstrapGridView1" OnHtmlDataCellPrepared="BootstrapGridView1_HtmlDataCellPrepared" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1">
                        <SettingsPopup>
                            <HeaderFilter MinHeight="140px"></HeaderFilter>
                        </SettingsPopup>
                        <SettingsPager PageSize="6" />
                        <SettingsSearchPanel Visible="true" ShowApplyButton="true" />
                        <Settings ShowHeaderFilterButton="true" />
                        <Columns>
                            <dx:BootstrapGridViewTextColumn FieldName="ID - Rutina" VisibleIndex="0">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn FieldName="dia" VisibleIndex="1">
                            </dx:BootstrapGridViewTextColumn>

                            <dx:BootstrapGridViewTextColumn FieldName="bloque" VisibleIndex="2">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn Visible="false" FieldName="nota_dia" VisibleIndex="3">
                            </dx:BootstrapGridViewTextColumn>

                            <dx:BootstrapGridViewTextColumn FieldName="nota_ejercicio" VisibleIndex="4">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn FieldName="ejercicio" VisibleIndex="5">
                            </dx:BootstrapGridViewTextColumn>
                        </Columns>
                    </dx:BootstrapGridView>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:rodfitgymConnectionString %>" SelectCommand="sp_Consulta_RUTINA_GENERAL" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>



    </div>

</asp:Content>
