<%@ Page Title="" Language="vb" AutoEventWireup="true" MasterPageFile="~/Site.master" CodeBehind="copysite.aspx.vb" Inherits="Dashboard.copysite" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script>
        function ProcessLoginCallback() {
            CallbackPanelgrid.PerformCallback();
        }
    </script>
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


        function mensaje() {
            alert("hola");

        }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="mainContent" runat="server">







    <dx:BootstrapFormLayout ID="BootstrapFormLayout1" runat="server" LayoutType="Vertical" AlignItemCaptionsInAllGroups="True">
        <SettingsItemCaptions HorizontalAlign="Center" />
        <SettingsItemHelpTexts HorizontalAlign="Center" />
        <SettingsItems HorizontalAlign="Center" />
        <Items>

            <dx:BootstrapLayoutGroup ColCount="12" Caption="Registro">
                <Items>


                    <dx:BootstrapLayoutItem Caption="Busqueda" ColSpanLg="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">

                                <dx:BootstrapComboBox ID="cboDias" runat="server">
                                    <Items>
                                        <dx:BootstrapListEditItem Text="Lunes" Value="1">
                                        </dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Martes" Value="2">
                                        </dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Miercoles" Value="3">
                                        </dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Jueves" Value="4">
                                        </dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Viernes" Value="5">
                                        </dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Sabado" Value="6">
                                        </dx:BootstrapListEditItem>
                                    </Items>
                                </dx:BootstrapComboBox>


                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Busqueda" ColSpanLg="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapComboBox DataSourceID="SqlDataSource3" ValueField="id"
                                    ValueType="System.String" TextField="bloque" runat="server" ID="cboBloque" SelectedIndex="0">


                                    <ValidationSettings ValidationGroup="Validation">
                                        <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                    </ValidationSettings>
                                    <ClientSideEvents SelectedIndexChanged="OnListBoxIndexChanged" />

                                </dx:BootstrapComboBox>
                                <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:rodfitgymConnectionString %>" SelectCommand="sp_Consulta_BLOQUES" SelectCommandType="StoredProcedure"></asp:SqlDataSource>


                                <%--            <dx:BootstrapComboBox ID="cboBloque" runat="server">
                                    <Items>
                                        <dx:BootstrapListEditItem Text="ENTRADA EN CALOR" Value="BQ-01">
                                        </dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="CALENTAMIENTO GENERAL" Value="BQ-02">
                                        </dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="BLOQUE ESPECIFICO" Value="BQ-03">
                                        </dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="BLOQUE PRINCIPAL" Value="BQ-04">
                                        </dx:BootstrapListEditItem>
                                    </Items>
                                </dx:BootstrapComboBox>--%>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>


                    <dx:BootstrapLayoutItem Caption="Busqueda" ColSpanLg="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">

                                <dx:BootstrapComboBox runat="server" ID="cbonivelSH" NullText="Nivel">
                                </dx:BootstrapComboBox>


                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Busqueda" ColSpanLg="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">

                                <dx:BootstrapComboBox runat="server" ID="cbogrupoSH" NullText="Grupo">
                                </dx:BootstrapComboBox>

                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>



                    <dx:BootstrapLayoutItem Caption="Busqueda" ColSpanLg="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">


                                <dx:BootstrapButton runat="server" Text="Buscar" SettingsBootstrap-RenderOption="Primary" OnClick="Unnamed_Click" AutoPostBack="false" UseSubmitBehavior="false">
                                    <%--                                    <ClientSideEvents Click="ProcessLoginCallback" />--%>
                                </dx:BootstrapButton>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>

                    <dx:BootstrapLayoutItem Caption="VISTA GENERAL DE FASES " ColSpanLg="12">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <%--<dx:ASPxCallbackPanel ID="CallbackPanelgrid" ClientInstanceName="CallbackPanelgrid" runat="server" OnCallback="CallbackPanel_Callback">
                                <PanelCollection>
                                    <dx:PanelContent runat="server">--%>
                                <asp:GridView ID="GridView1" CssClass=" container-fluid  text-center dxbs-table table table-bordered table-sm" runat="server" OnRowDeleting="OnRowDeleting" OnRowDataBound="OnRowDataBound" AutoGenerateColumns="false">

                                    <Columns>
                                        <asp:BoundField DataField="IDRUTINA" HeaderText="ID DE RUTINA" />
                                        <asp:BoundField DataField="TERMINOUP" HeaderText="TERMINO ARRIBA" />
                                        <asp:BoundField DataField="nota_ejercicio" HeaderText="TERMINO" />
                                        <asp:BoundField DataField="ejercicio" HeaderText="EJERCICIO" />
                                        <asp:BoundField DataField="youtube" HeaderText="VIDEO-ID" />
                                        <asp:BoundField DataField="TERMINODOWM" HeaderText="TERMINO ABAJO " />
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:LinkButton CssClass="btn btn-primary" ID="lnkSelect" runat="server" Text="Buscar" OnClientClick="return GetSelectedRow(this);" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:CommandField Visible="false" ControlStyle-CssClass="btn btn-danger" ShowDeleteButton="True" ButtonType="Button" />
                                    </Columns>
                                       <SettingsBehavior AllowCellMerge="true" />
                                    <HeaderStyle BackColor="#3AC0F2" ForeColor="White"></HeaderStyle>
                                </asp:GridView>

                                <%--</dx:PanelContent>
                                </PanelCollection>
                            </dx:ASPxCallbackPanel>--%>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>






                </Items>
            </dx:BootstrapLayoutGroup>
        </Items>
    </dx:BootstrapFormLayout>


    <script type="text/javascript">
        function GetSelectedRow(lnk) {
            var row = lnk.parentNode.parentNode;
            window.location = "copysite.aspx?ID=" + row.cells[0].innerHTML + "&Dia=" + document.getElementById('mainContent_BootstrapFormLayout1_cboDias_I').value + "&Bloque=" + document.getElementById('mainContent_BootstrapFormLayout1_cboBloque_I').value + "&Nivel=" + document.getElementById('mainContent_BootstrapFormLayout1_cbonivelSH_I').value + "&Grupo=" + document.getElementById('mainContent_BootstrapFormLayout1_cbogrupoSH_I').value;
            return false;
        }

    </script>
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
                                <dx:BootstrapButton runat="server" CausesValidation="False" ID="BtnSave" AutoPostBack="false" UseSubmitBehavior="false" OnClick="BtnSave_Click" SettingsBootstrap-RenderOption="Secondary">
                                    <CssClasses Icon="fa fa-save" />
                                    <SettingsBootstrap RenderOption="Success" Sizing="Large" />

                                </dx:BootstrapButton>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Editar" ColSpanLg="4" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapButton runat="server" CausesValidation="False" AutoPostBack="false" ID="btnedit" OnClick="btnedit_Click" UseSubmitBehavior="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                                    <CssClasses Icon="fa fa-edit" />
                                    <SettingsBootstrap RenderOption="Warning" Sizing="Large" />

                                </dx:BootstrapButton>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Eliminar" ColSpanLg="4" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">

                                <dx:BootstrapButton runat="server" CausesValidation="False" UseSubmitBehavior="false" ID="btndelete" OnClick="btndelete_Click" AutoPostBack="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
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

    <dx:BootstrapFormLayout ID="BootstrapFormLayout3" runat="server" LayoutType="Vertical" AlignItemCaptionsInAllGroups="True">
        <SettingsItemCaptions HorizontalAlign="Center" />
        <SettingsItemHelpTexts HorizontalAlign="Center" />
        <SettingsItems HorizontalAlign="Center" />
        <Items>

            <dx:BootstrapLayoutGroup ColCount="12" Caption="Registro">
                <Items>
                    <dx:BootstrapLayoutItem Caption="Día" ColSpanLg="4">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapComboBox runat="server" ID="cbxdia" NullText="Dia">
                                </dx:BootstrapComboBox>


                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Semana" ColSpanLg="4" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapComboBox runat="server" ID="CboxSemana" NullText=" ID - Semana">
                                    <ClearButton DisplayMode="OnHover" />

                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="ID - RUTINA" ColSpanLg="4">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapTextBox ID="textrutina" NullText="ID - RUTINA" runat="server"></dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>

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
                                <dx:BootstrapComboBox runat="server" ID="CBOXCLIENTE" DataSourceID="SQL1" ValueField="ID" TextField="nombreejercicio"
                                    ValueType="System.String" TextFormatString="nombreejercicio" NullText="Terminos">
                                </dx:BootstrapComboBox>
                                <asp:SqlDataSource ID="SQL1" runat="server" ConnectionString="<%$ ConnectionStrings:rodfitgymConnectionString %>" SelectCommand="sp_Consulta_ejercicio" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>

                    <dx:BootstrapLayoutItem Caption="Terminos" ColSpanLg="4">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapComboBox runat="server" ID="txtentradacalorNota" NullText="Terminos">
                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>

                    <dx:BootstrapLayoutItem Caption="Bloque de Rutina" ColSpanLg="4">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
         <%--                       <dx:BootstrapComboBox runat="server" ID="Bloque" SelectedIndex="0">
                                    <Items>
                                        <dx:BootstrapListEditItem Text="ENTRADA EN CALOR" Value="BQ-01" />
                                        <dx:BootstrapListEditItem Text="CALENTAMIENTO GENERAL" Value="BQ-02" />
                                        <dx:BootstrapListEditItem Text="BLOQUE ESPECIFICO" Value="BQ-03" />
                                        <dx:BootstrapListEditItem Text="BLOQUE PRINCIPAL" Value="BQ-04" />

                                    </Items>

                                    <ClientSideEvents SelectedIndexChanged="OnListBoxIndexChanged" />

                                </dx:BootstrapComboBox>--%>
                                <dx:BootstrapComboBox DataSourceID="SqlDataSource1" ValueField="id"
                                    ValueType="System.String" TextField="bloque" runat="server" ID="Bloque" SelectedIndex="0">


                                    <ValidationSettings ValidationGroup="Validation">
                                        <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                    </ValidationSettings>
                                    <ClientSideEvents SelectedIndexChanged="OnListBoxIndexChanged" />

                                </dx:BootstrapComboBox>
                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:rodfitgymConnectionString %>" SelectCommand="sp_Consulta_BLOQUES" SelectCommandType="StoredProcedure"></asp:SqlDataSource>





                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>

                    <dx:BootstrapLayoutItem Caption="Nivel" ColSpanLg="4" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapComboBox runat="server" ID="cbxnivel" NullText="Nivel">
                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>


                    <dx:BootstrapLayoutItem Caption="Grupo" ColSpanLg="4" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapComboBox runat="server" ID="cbxgrupo" NullText="Grupo">
                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>





                    <dx:BootstrapLayoutItem Caption="Termino Parte de Arriba" ColSpanLg="4">
                        <ContentCollection>
                            <dx:ContentControl runat="server">

                                <dx:BootstrapComboBox runat="server" ID="cboxTERarriba" NullText="Terminos">
                                </dx:BootstrapComboBox>



                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Termino Parte de Abajo" ColSpanLg="4">
                        <ContentCollection>
                            <dx:ContentControl runat="server">

                                <dx:BootstrapComboBox runat="server" ID="cboxTERabajo" NullText="Terminos">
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





</asp:Content>
