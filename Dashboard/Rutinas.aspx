<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.master" CodeBehind="Rutinas.aspx.vb" Inherits="Dashboard.Rutinas" %>

<%@ Register Assembly="DevExpress.Web.v22.2, Version=22.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Data.Linq" TagPrefix="dx" %>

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
    <script>
        var postponedCallbackRequired = false;
        function OnListBoxIndexChanged(s, e) {
            if (CallbackPanel.InCallback())
                postponedCallbackRequired = true;
            else
                CallbackPanel.PerformCallback();
        }
        function OnEndCallback(s, e) {
            if (postponedCallbackRequired) {
                CallbackPanel.PerformCallback();
                postponedCallbackRequired = false;
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="mainContent" runat="server">
    <%--    <link href="Content/font-awesome/css/all.css" rel="stylesheet" />
    <script src="Content/font-awesome/js/all.js"></script>--%>
    <br />

    <div class=" table-responsive-sm "></div>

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


    <br />
    <br />

    <div class="container">
        <br />
        <div class="main">
            <!-- Another variation with a button -->
            <div class="input-group">

                <dx:BootstrapTextBox ID="txtidrutina" NullText="ID DE RUTINA" runat="server"></dx:BootstrapTextBox>

                <div class="input-group-append">

                    <dx:BootstrapButton runat="server" CausesValidation="False" OnClick="buscar_Click" UseSubmitBehavior="false" AutoPostBack="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                        <CssClasses Icon="fa fa-search" />
                        <SettingsBootstrap RenderOption="Secondary" Sizing="Normal" />
                        <ClientSideEvents Click="function(s, e) { popupControl.PerformCallback(); }" />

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
                        <dx:BootstrapLayoutItem Caption="Guardar" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapButton runat="server" CausesValidation="False" ID="btnsave" UseSubmitBehavior="false" AutoPostBack="false" OnClick="guardar_Click" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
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
                                    <dx:BootstrapButton runat="server" CausesValidation="False" UseSubmitBehavior="false" AutoPostBack="false" OnClick="EDITAR_Click" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                                        <CssClasses Icon="fa fa-edit" />
                                        <SettingsBootstrap RenderOption="Warning" Sizing="Large" />
                                    </dx:BootstrapButton>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption=" " ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <%--      <dx:BootstrapButton runat="server" CausesValidation="False" UseSubmitBehavior="false" AutoPostBack="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                                        <CssClasses Icon="fa fa-trash" />
                                        <SettingsBootstrap RenderOption="Danger" Sizing="Large" />
                                    </dx:BootstrapButton>--%>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>

                    </Items>
                </dx:BootstrapLayoutGroup>
            </Items>
        </dx:BootstrapFormLayout>

        <button type="button" class="btn btn-info bttn-circle bttn-xs" runat="server" id="Button1" onclick="entradaPOP2.Show();">
            <i class="fa fa-lamp"></i>
        </button>
        <dx:PanelContent ID="PanelContent2" runat="server">
            <dx:ASPxCallbackPanel runat="server" ID="ASPxCallbackPanel2" ClientInstanceName="CallbackPanel" RenderMode="Div">
                <ClientSideEvents EndCallback="OnEndCallback"></ClientSideEvents>
                <PanelCollection>
                    <dx:PanelContent ID="PanelContent1" runat="server">
                        <asp:Repeater runat="server" DataSourceID="SqlDataSource2" ID="Repeater2">
                            <ItemTemplate>
                                <dx:ASPxFormLayout runat="server" CssClass="custom-form-layout">
                                    <Items>
                                        <dx:LayoutItem Caption="ID">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer>
                                                    <dx:ASPxLabel ID="EmployeeIDLabel" runat="server" Text='<%#Eval("Bloque")%>' />
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                    </Items>
                                </dx:ASPxFormLayout>
                            </ItemTemplate>
                        </asp:Repeater>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
        </dx:PanelContent>
        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:rodfitgymConnectionString %>" SelectCommand="sp_Consulta_CONTEO_BLOQUE" SelectCommandType="StoredProcedure" ProviderName="<%$ ConnectionStrings:rodfitgymConnectionString.ProviderName %>">
            <SelectParameters>
                <asp:Parameter DefaultValue="0" Name="Bloque" Type="String" />
            </SelectParameters>

        </asp:SqlDataSource>


        <dx:BootstrapPopupControl PopupElementCssSelector="#default-popup-control-5"
            ID="PoPMensaje" runat="server" ClientInstanceName="popupControl" Modal="True" ShowFooter="true" ShowHeader="true" ShowCloseButton="true" CloseAction="CloseButton" Width="400px" AllowDragging="True" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter">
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

        <%--<dx:ASPxPopupControl ID="ASPxPopupControl1" runat="server" ClientInstanceName="popupControl" Height="83px" Modal="True" CloseAction="CloseButton" Width="207px" AllowDragging="True" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter">
            <ContentCollection>
                <dx:PopupControlContentControl runat="server">
                    Text:<dx:ASPxTextBox ID="txtPopup" runat="server" Width="170px" ClientInstanceName="txtPopup">
                    </dx:ASPxTextBox>
                    <br />
                    <br />
                    <table style="border: none">
                        <tr>
                            <td>
                                <dx:ASPxButton ID="btnOK" runat="server" AutoPostBack="False" Text="OK" Width="80px" OnClick="btnOK_Click">
                                </dx:ASPxButton>
                            </td>
                            <td>
                                <dx:ASPxButton ID="btnCancel" runat="server" AutoPostBack="False" ClientInstanceName="btnCancel"
                                    Text="Cancel" Width="80px">
                                    <ClientSideEvents Click="function(s, e) {
	popupControl.Hide();
}" />
                                </dx:ASPxButton>
                            </td>
                        </tr>
                    </table>
                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>--%>


        <dx:BootstrapFormLayout ID="BootstrapFormLayout1" runat="server" LayoutType="Vertical" AlignItemCaptionsInAllGroups="True">
            <SettingsItemCaptions HorizontalAlign="Center" />
            <SettingsItemHelpTexts HorizontalAlign="Center" />
            <SettingsItems HorizontalAlign="Center" />
            <Items>
                <dx:BootstrapLayoutGroup ColCount="12" Caption="Registro">
                    <Items>

                        <dx:BootstrapLayoutItem Caption="ID de rutina" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <asp:Label ID="txtRUID" runat="server" Text="Label"></asp:Label>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>

                        <dx:BootstrapLayoutItem Caption="Ejercicio" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">

                                    <dx:ASPxComboBox ID="CBOXCLIENTE" Width="285" Theme="iOS" ClientInstanceName="CBOXCLIENTE" runat="server" DataSourceID="SQL1" ValueField="ID"
                                        ValueType="System.String" TextFormatString="{1}" EnableCallbackMode="true" CallbackPageSize="30" SelectedIndex="0">
                                        <Columns>
                                            <dx:ListBoxColumn FieldName="id" Caption="ID" Width="220" />
                                            <dx:ListBoxColumn FieldName="nombreejercicio" Caption="Ejercicio" Width="220" />
                                        </Columns>
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="Es Requerido" />
                                        </ValidationSettings>
                                    </dx:ASPxComboBox>
                                    <asp:SqlDataSource ID="SQL1" runat="server" ConnectionString="<%$ ConnectionStrings:rodfitgymConnectionString %>" SelectCommand="sp_Consulta_ejercicio" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>

                        <dx:BootstrapLayoutItem Caption="Terminos" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">

                                    <dx:BootstrapComboBox runat="server" ID="txtentradacalorNota" NullText="Terminos">
                                        <%--     <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>--%>
                                    </dx:BootstrapComboBox>



                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>

                        <dx:BootstrapLayoutItem Caption="Bloque de Rutina" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapComboBox DataSourceID="SqlDataSource3" ValueField="id"
                                        ValueType="System.String" TextField="bloque" runat="server" ID="Bloque" SelectedIndex="0">


                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                        <ClientSideEvents SelectedIndexChanged="OnListBoxIndexChanged" />

                                    </dx:BootstrapComboBox>
                                    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:rodfitgymConnectionString %>" SelectCommand="sp_Consulta_BLOQUES" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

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





                        <dx:BootstrapLayoutItem Caption="Termino Parte de Arriba" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">

                                    <dx:BootstrapComboBox runat="server" ID="cboxTERarriba" NullText="Terminos">
                                        <%--     <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>--%>
                                    </dx:BootstrapComboBox>



                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Termino Parte de Abajo" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">

                                    <dx:BootstrapComboBox runat="server" ID="cboxTERabajo" NullText="Terminos">
                                        <%--     <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>--%>
                                    </dx:BootstrapComboBox>



                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="repeticiones" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">


                                    <dx:BootstrapTextBox ID="txtrepeticion" NullText="Repeticiones" runat="server"></dx:BootstrapTextBox>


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
