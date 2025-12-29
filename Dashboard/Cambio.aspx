<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.master" CodeBehind="Cambio.aspx.vb" Inherits="Dashboard.Cambio" %>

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

                <div class="input-group-append">

                    <dx:BootstrapButton runat="server" CausesValidation="False" AutoPostBack="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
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
        <button type="button" class="btn btn-info bttn-circle bttn-xl" runat="server" id="youtubecut" onclick="entradaPOP1.Show();">
            <i class="fa fa-lamp"></i>
        </button>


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

                        <dx:BootstrapLayoutItem Caption="Cliente" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">

                                    <dx:ASPxComboBox ID="CBOXCLIENTE" Width="285" Theme="iOS" ClientInstanceName="ClientCustomersComboBox" runat="server" DataSourceID="SqlDataSource2" ValueField="correo"
                                        ValueType="System.String" TextFormatString="{0}" EnableCallbackMode="true" CallbackPageSize="30" SelectedIndex="0"
                                        OnItemTextCellPrepared="customersComboBox_ItemTextCellPrepared" OnItemRowPrepared="customersComboBox_ItemRowPrepared">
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

                        <dx:BootstrapLayoutItem Caption="Firma" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <asp:Label CssClass="badge badge-info" ID="IDfirma" runat="server" Text="Label"></asp:Label>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Firma" ColSpanMd="12">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapGridView runat="server" EnableRowsCache="False" DataSourceID="SqlDataSource3"  AutoGenerateColumns="False" KeyFieldName="correo">
                                        <SettingsEditing Mode="PopupEditForm"></SettingsEditing>
                                         <SettingsEditing Mode="Inline"></SettingsEditing>
    <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
                                        <SettingsPopup>
                                            <HeaderFilter MinHeight="140px"></HeaderFilter>
                                        </SettingsPopup>

                                        <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
                                        <Columns>
                                            <dx:BootstrapGridViewTextColumn FieldName="correo" ReadOnly="True" VisibleIndex="0">
                                            </dx:BootstrapGridViewTextColumn>
                                            <dx:BootstrapGridViewTextColumn FieldName="personal" VisibleIndex="1">
                                            </dx:BootstrapGridViewTextColumn>
                                            <dx:BootstrapGridViewDateColumn FieldName="cumple" VisibleIndex="2">
                                            </dx:BootstrapGridViewDateColumn>
                                            <dx:BootstrapGridViewTextColumn FieldName="estado" VisibleIndex="3">
                                            </dx:BootstrapGridViewTextColumn>
                                            <dx:BootstrapGridViewTextColumn FieldName="SEMANA" VisibleIndex="4">
                                            </dx:BootstrapGridViewTextColumn>
                                            <dx:BootstrapGridViewTextColumn FieldName="privilegios" VisibleIndex="5">
                                            </dx:BootstrapGridViewTextColumn>
                                            <dx:BootstrapGridViewTextColumn FieldName="celular" VisibleIndex="6">
                                            </dx:BootstrapGridViewTextColumn>
                                            <dx:BootstrapGridViewTextColumn FieldName="grupo" VisibleIndex="7">
                                            </dx:BootstrapGridViewTextColumn>
                                            <dx:BootstrapGridViewTextColumn FieldName="nivel" VisibleIndex="8">
                                            </dx:BootstrapGridViewTextColumn>
                                            <dx:BootstrapGridViewTextColumn FieldName="foto" VisibleIndex="9">
                                            </dx:BootstrapGridViewTextColumn>
                                        </Columns>
                                    </dx:BootstrapGridView>
                                    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:default %>" SelectCommand="sp_Consulta_Usuario_datos_todos" SelectCommandType="StoredProcedure" UpdateCommandType="StoredProcedure" UpdateCommand="SP_UPDATE_usuario">
                                        <UpdateParameters>
                                            <asp:Parameter Name="correo" Type="String" />
                                            <asp:Parameter Name="personal" Type="String" />
                                            <asp:Parameter DbType="Date" Name="cumple" />
                                            <asp:Parameter Name="idsemana" Type="String" />
                                            <asp:Parameter Name="privilegios" Type="String" />
                                            <asp:Parameter Name="celular" Type="String" />
                                            <asp:Parameter Name="grupo" Type="Int32" />
                                            <asp:Parameter Name="nivel" Type="Int32" />
                                            <asp:Parameter Name="firma" Type="String" />
                                        </UpdateParameters>
                                    </asp:SqlDataSource>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>

                    </Items>
                </dx:BootstrapLayoutGroup>
            </Items>
        </dx:BootstrapFormLayout>


        <dx:ASPxPopupControl CssClass="  " ID="entradaPOP1" runat="server" Modal="true" HeaderText="Rutinas"
            PopupElementID="body" ClientInstanceName="entradaPOP1" CloseAction="CloseButton" PopupAction="None"
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" AllowDragging="True" Theme="iOS">
            <ContentCollection>
                <dx:PopupControlContentControl runat="server">
                    <%--                    <dx:BootstrapComboBox ID="diaSelect" ClientInstanceName="diaSelect" runat="server"></dx:BootstrapComboBox>--%>

                    <dx:BootstrapGridView ID="BootstrapGridView1" runat="server" OnHtmlDataCellPrepared="BootstrapGridView1_HtmlDataCellPrepared" AutoGenerateColumns="False" DataSourceID="SqlDataSource1">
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




        <br />


    </div>

</asp:Content>
