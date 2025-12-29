<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.master" CodeBehind="control.aspx.vb" Inherits="Dashboard.control" %>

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
    <script type="text/javascript">
        function ShowLoginWindow() {
            modald.Show();
        }

    </script>
    <script type="text/javascript">
        function ShowNotaWindow() {
            registroNota.Show();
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
                <dx:BootstrapTextBox ID="BootstrapTextBox1" NullText="ID DE RUTINA" runat="server"></dx:BootstrapTextBox>

                <div class="input-group-append ">

                    <dx:BootstrapButton runat="server" CausesValidation="False" 
                        AutoPostBack="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                        <CssClasses Icon="fa fa-search" />
                        <SettingsBootstrap RenderOption="Secondary" Sizing="Normal" />
                    </dx:BootstrapButton>


                </div>
            </div>

        </div>
        <div class="text-left"></div>

        <button runat="server" id="Newregist" type="button" onclick="entradaPOP2.Show();" class="btn btn-info bttn-circle bttn-xl">
            <i class="fa fa-plus"></i>
        </button>

        <dx:BootstrapPopupControl PopupElementCssSelector="#default-popup-control-5"
            ID="PoPMensaje" runat="server"
            ClientInstanceName="popupControl"
            Modal="True" ShowFooter="true" ShowHeader="true" ShowCloseButton="true"
            CloseAction="CloseButton" Width="400px" AllowDragging="True"
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter"
            EnableViewState="False" PopupHorizontalOffset="40" PopupVerticalOffset="40" AutoUpdatePosition="true">
            <HeaderTemplate>
                <h4 class="text-primary">
                    <span class="<%=logo%>"></span>Información
                </h4>
            </HeaderTemplate>
            <FooterTemplate>
                <dx:BootstrapButton runat="server" Text="OK" AutoPostBack="false" UseSubmitBehavior="false">
                    <ClientSideEvents Click="function(s, e) {popupControl.Hide();}" />

                </dx:BootstrapButton>
            </FooterTemplate>
            <ContentCollection>
                <dx:ContentControl>
                    <p><%=mensajePoP%></p>
                </dx:ContentControl>
            </ContentCollection>

        </dx:BootstrapPopupControl>

        <dx:BootstrapFormLayout ID="BootstrapFormLayout2" runat="server" LayoutType="Vertical" AlignItemCaptionsInAllGroups="True">
            <SettingsItemCaptions HorizontalAlign="Center" />
            <SettingsItemHelpTexts HorizontalAlign="Center" />
            <SettingsItems HorizontalAlign="Center" />
            <Items>
                <dx:BootstrapLayoutGroup ColCount="12" Caption="Herramientas"  >
                    <Items>
                        <dx:BootstrapLayoutItem Caption="Asignar Rutina" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapButton runat="server" CausesValidation="False" AutoPostBack="false" OnClick="Unnamed2_Click" UseSubmitBehavior="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                                        <CssClasses Icon="fa fa-edit" />
                                        <SettingsBootstrap RenderOption="Warning" Sizing="Large" />
                                        <ClientSideEvents Click="function(s, e) { e.processOnServer = ASPxClientEdit.ValidateGroup('Validation'); }" />

                                    </dx:BootstrapButton>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>

                        <dx:BootstrapLayoutItem Caption="Restablecer Listado" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapButton runat="server" CausesValidation="False" AutoPostBack="false" UseSubmitBehavior="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                                        <CssClasses Icon="fa fa-edit" />
                                        <SettingsBootstrap RenderOption="Danger" Sizing="Large" />
                                        <ClientSideEvents Click="function(s, e) { ShowLoginWindow(); }" />
                                    </dx:BootstrapButton>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Registrar Nota de Día" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapButton runat="server" CausesValidation="False" AutoPostBack="false" UseSubmitBehavior="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                                        <CssClasses Icon="fa fa-edit" />
                                        <SettingsBootstrap RenderOption="Danger" Sizing="Large" />
                                        <ClientSideEvents Click="function(s, e) { ShowNotaWindow(); }" />

                                    </dx:BootstrapButton>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                    </Items>
                </dx:BootstrapLayoutGroup>
            </Items>
        </dx:BootstrapFormLayout>

        <dx:ASPxPopupControl Width="800px" Height="650px" ID="registroNota" runat="server" Modal="True" HeaderText="Notas"
            PopupElementID="body" ClientInstanceName="registroNota" CloseAction="CloseButton"
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" AllowDragging="True" Theme="iOS" CloseOnEscape="True"
            ShowPinButton="True" ShowRefreshButton="True" ShowCollapseButton="True" ShowMaximizeButton="True"
            Maximized="true"
            AllowResize="true" EnableViewState="False" AutoUpdatePosition="true"
            ScrollBars="Vertical" ShowFooter="false" FooterText="" PopupAnimationType="Fade">


            <ContentCollection>
                <dx:PopupControlContentControl runat="server">


                    <dx:BootstrapFormLayout Width="100%" runat="server">
                        <Items>
                            <dx:BootstrapLayoutItem HorizontalAlign="Right" ShowCaption="False" ColSpanMd="12">
                                <ContentCollection>
                                    <dx:ContentControl>
                                        <dx:BootstrapButton runat="server" OnClick="EditarNota_Click" CausesValidation="False" AutoPostBack="false" UseSubmitBehavior="false"  Text="Guardar Edición" SettingsBootstrap-RenderOption="Warning">
                                            <ClientSideEvents Click="function(s, e) { e.processOnServer = ASPxClientEdit.ValidateGroup('Validationmodal'); }" />

                                        </dx:BootstrapButton>
                                        <dx:BootstrapButton runat="server" Text="Guardar"  CausesValidation="False" OnClick="GuadarNota_Click" AutoPostBack="false" UseSubmitBehavior="false"  SettingsBootstrap-RenderOption="Success"  >
                                            <ClientSideEvents Click="function(s, e) { e.processOnServer = ASPxClientEdit.ValidateGroup('Validationmodal'); }" />

                                        </dx:BootstrapButton>
                                        <dx:BootstrapButton runat="server" Text="Cancel" SettingsBootstrap-RenderOption="Danger" CausesValidation="False" AutoPostBack="false" UseSubmitBehavior="false" >
                                            <ClientSideEvents Click="function(s, e) { registroNota.Hide(); }" />
                                        </dx:BootstrapButton>
                                    </dx:ContentControl>
                                </ContentCollection>
                            </dx:BootstrapLayoutItem>
                            <dx:BootstrapLayoutGroup Caption="Registro de Nota Diaria">
                                <Items>
                                    <dx:BootstrapLayoutItem CssClasses-Control="input-group-append text-center " Caption="Buscar" ColSpanXs="12">
                                        <ContentCollection>
                                            <dx:ContentControl runat="server">
                                                <dx:ASPxComboBox ID="cboxBuscarDia" Theme="iOS" runat="server" ValueType="System.String">
                                                    <ClearButton DisplayMode="OnHover" />
                                                    <ValidationSettings ValidationGroup="ValidationBuscar">
                                                        <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                                <dx:ASPxComboBox ID="cboxBuscarsemana"  Theme="iOS" runat="server" ValueType="System.String">
                                                    <ClearButton DisplayMode="OnHover" />
                                                    <ValidationSettings ValidationGroup="ValidationBuscar">
                                                        <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                                <%--         <dx:BootstrapComboBox ID="BootstrapComboBox1" runat="server" ValueType="System.String">
                                                        <ClearButton DisplayMode="OnHover" />
                                                    <ValidationSettings ValidationGroup="ValidationBuscar">
                                                        <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                                    </ValidationSettings>
                                                </dx:BootstrapComboBox>
                                                <dx:BootstrapComboBox ID="BootstrapComboBox2" runat="server" ValueType="System.String">
                                                        <ClearButton DisplayMode="OnHover" />
                                                    <ValidationSettings ValidationGroup="ValidationBuscar">
                                                        <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                                    </ValidationSettings>
                                                </dx:BootstrapComboBox>--%>
                                                <dx:BootstrapButton runat="server"  OnClick="buscarNota_Click" CausesValidation="False" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                                                    <CssClasses Icon="fa fa-search" />
                                                    <SettingsBootstrap RenderOption="Secondary" Sizing="Normal" />
                                                    <ClientSideEvents Click="function(s, e) { e.processOnServer = ASPxClientEdit.ValidateGroup('ValidationBuscar'); }" />

                                                </dx:BootstrapButton>

                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:BootstrapLayoutItem>
                                    <dx:BootstrapLayoutItem Caption="ID" ColSpanXs="12">
                                        <ContentCollection>
                                            <dx:ContentControl runat="server">
                                                <asp:TextBox ID="idnotapop" CssClass="form-control" runat="server"></asp:TextBox>
                                             <%--   <asp:Label CssClass="badge badge-info" ID="idnotapop" runat="server" Text=""></asp:Label>--%>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:BootstrapLayoutItem>
                                    <dx:BootstrapLayoutItem  ColSpanMd="6" Caption="Día">
                                        <ContentCollection>
                                            <dx:ContentControl CssClass="embed-responsive" runat="server">
                                                <dx:ASPxComboBox Theme="iOS" ValueType="System.String"     CssClass="  form-control-sm " ButtonStyle-CssClass=" btn  btn-group-sm btn-warning" runat="server" ID="cboxDiaNota" NullText="Dia">
                                                    <ValidationSettings ValidationGroup="Validationmodal">
                                                        <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:BootstrapLayoutItem>
                                    <dx:BootstrapLayoutItem ColSpanMd="6" Caption="Semana" >
                                        <ContentCollection>
                                            <dx:ContentControl runat="server">
                                                <dx:ASPxComboBox Theme="iOS" ValueType="System.String" CssClass="  form-control-sm " ButtonStyle-CssClass=" btn  btn-group-sm btn-warning"  runat="server" ID="cboxSemanaNota" NullText=" ID - Semana">
                                                    <ClearButton DisplayMode="OnHover" />
                                                    <ValidationSettings ValidationGroup="Validationmodal">
                                                        <RequiredField IsRequired="true" ErrorText="Privilegio es requerido" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:BootstrapLayoutItem>
                                    <dx:BootstrapLayoutItem Caption="Nota" ColSpanMd="12">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:BootstrapMemo ID="txtnota" runat="server" Rows="4">

                                                    <ValidationSettings ValidationGroup="Validationmodal">
                                                        <RequiredField IsRequired="true" ErrorText="Privilegio es requerido" />
                                                    </ValidationSettings>
                                                </dx:BootstrapMemo>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:BootstrapLayoutItem>
                                    <dx:BootstrapLayoutItem Caption="Notas Registradas" ColSpanMd="12">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:ContentControl runat="server">
                                                    <dx:BootstrapGridView ID="BootstrapGridView2" Width="100%"
                                                        CssClasses-Table="table-responsive  table-responsive-sm"
                                                        CssClasses-Control="table-responsive-sm"
                                                        runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource2">
                                                        <SettingsSearchPanel Visible="true" ShowApplyButton="true" />
                                                        <CssClasses Table=" table-responsive  table-responsive-sm " Control=" table-responsive-sm  dxbs-gridview   "></CssClasses>
                                                        <Settings ShowHeaderFilterButton="true" />
                                                        <SettingsPager PageSize="6" />
                                                        <SettingsPopup>
                                                            <HeaderFilter MinHeight="140px"></HeaderFilter>
                                                        </SettingsPopup>
                                                        <Columns>
                                                            <dx:BootstrapGridViewTextColumn FieldName="dia" Width="33%" VisibleIndex="0">
                                                            </dx:BootstrapGridViewTextColumn>
                                                            <dx:BootstrapGridViewTextColumn FieldName="nota" Width="33%" VisibleIndex="1">
                                                            </dx:BootstrapGridViewTextColumn>
                                                            <dx:BootstrapGridViewTextColumn FieldName="Semana" Width="33%" VisibleIndex="2">
                                                            </dx:BootstrapGridViewTextColumn>
                                                        </Columns>
                                                    </dx:BootstrapGridView>
                                                    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:rodfitgymConnectionString %>" SelectCommand="sp_consulta_notas" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                </dx:ContentControl>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:BootstrapLayoutItem>
                                </Items>
                            </dx:BootstrapLayoutGroup>
                            
                        </Items>
                    </dx:BootstrapFormLayout>


                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>
        <dx:BootstrapPopupControl ID="modald" runat="server" ClientInstanceName="modald" ShowFooter="true"
            PopupElementCssSelector="#info-popup-control" CloseAction="CloseButton"
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Width="500px">
            <HeaderTemplate>
                <h4 class="text-primary">
                    <span class="fa fa-info-circle"></span>Editar Perfil
                </h4>
            </HeaderTemplate>
            <FooterTemplate>
                <dx:BootstrapButton runat="server" Text="Restablecer Rutinas" OnClick="Unnamed_Click" SettingsBootstrap-RenderOption="Primary" AutoPostBack="false" UseSubmitBehavior="false">
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="Cerrar" SettingsBootstrap-RenderOption="Warning" AutoPostBack="false" UseSubmitBehavior="false">
                    <ClientSideEvents Click="function(s, e) { modald.Hide(); }" />
                </dx:BootstrapButton>
            </FooterTemplate>
            <ContentCollection>
                <dx:ContentControl>
                    <p>Esta seguro que desea Restablecer las Rutinas?.</p>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>


        <dx:BootstrapFormLayout ID="BootstrapFormLayout1" runat="server" LayoutType="Vertical" AlignItemCaptionsInAllGroups="True">
            <SettingsItemCaptions HorizontalAlign="Center" />
            <SettingsItemHelpTexts HorizontalAlign="Center" />
            <SettingsItems HorizontalAlign="Center" />
            <Items>
                <dx:BootstrapLayoutGroup ColCount="12" Caption="Registro"  >
                    <Items>

                        <%--                        <dx:BootstrapLayoutItem Caption="Cliente" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">

                                    <dx:ASPxComboBox ID="CBOXCLIENTE" Width="285" Theme="iOS" ClientInstanceName="ClientCustomersComboBox" runat="server" DataSourceID="SqlDataSource2" ValueField="correo"
                                        ValueType="System.String" TextFormatString="{0}" EnableCallbackMode="true" CallbackPageSize="30" SelectedIndex="0"
                                        OnItemTextCellPrepared="customersComboBox_ItemTextCellPrepared" OnItemRowPrepared="customersComboBox_ItemRowPrepared">
                                        <Columns>
                                            <dx:ListBoxColumn FieldName="Nombre" Width="220" />
                                            <dx:ListBoxColumn FieldName="Correo" Width="220" />
                                            <dx:ListBoxColumn FieldName="Estado" Width="160" />

               
                                        </Columns>
                              
                                    </dx:ASPxComboBox>
                                    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:rodfitgymConnectionString %>" SelectCommand="sp_Consulta_USUARIO_SIN_ASIGNAR" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>--%>

                        <dx:BootstrapLayoutItem Caption="Día" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapComboBox runat="server" ID="cbxdia" NullText="Dia">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapComboBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Semana" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapComboBox runat="server" ID="CboxSemana" NullText=" ID - Semana">
                                        <ClearButton DisplayMode="OnHover" />
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="Privilegio es requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapComboBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="ID - RUTINA" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapComboBox runat="server" ID="cboxrutina" NullText="ID - RUTINA">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapComboBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>



                    </Items>
                </dx:BootstrapLayoutGroup>
            </Items>
        </dx:BootstrapFormLayout>


        <dx:ASPxPopupControl Width="100%" Height="100%" CssClass="  " ID="entradaPOP2" runat="server" Modal="True" HeaderText="Rutinas"
            PopupElementID="body" ClientInstanceName="entradaPOP2" CloseAction="CloseButton" PopupAction="None"
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" AllowDragging="True" Theme="iOS" CloseOnEscape="True"
            ShowPinButton="True" ShowRefreshButton="True" ShowCollapseButton="True" ShowMaximizeButton="True"
            Maximized="false"
            AllowResize="false"
            ScrollBars="None" ShowFooter="false" FooterText="" PopupAnimationType="Fade">


            <ContentCollection>
                <dx:PopupControlContentControl runat="server">

                    <dx:BootstrapGridView ID="BootstrapGridView1" Width="100%" CssClasses-Table=" table-responsive  table-responsive-sm " CssClasses-Control=" table-responsive-sm  dxbs-gridview container  " runat="server" OnHtmlDataCellPrepared="BootstrapGridView1_HtmlDataCellPrepared" AutoGenerateColumns="False" DataSourceID="SqlDataSource1">
                        <%--      <SettingsPopup>
                        <HeaderFilter MinHeight="140px"></HeaderFilter>
                    </SettingsPopup>--%>
                        <SettingsSearchPanel Visible="true" ShowApplyButton="true" />
                        <Settings ShowHeaderFilterButton="true" />
                        <SettingsPager PageSize="5" />
                        <Columns>
                            <dx:BootstrapGridViewTextColumn FieldName="ID - Rutina" VisibleIndex="0">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn FieldName="dia" VisibleIndex="1">
                            </dx:BootstrapGridViewTextColumn>

                            <dx:BootstrapGridViewTextColumn FieldName="bloque" VisibleIndex="2">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn  Visible="false" FieldName="nota_dia" VisibleIndex="3">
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



        <br />


    </div>

</asp:Content>
