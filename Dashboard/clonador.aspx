<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.master" CodeBehind="clonador.aspx.vb" Inherits="Dashboard.clonador" %>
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

    
    


    <dx:BootstrapFormLayout ID="BootstrapFormLayout4" runat="server" LayoutType="Vertical" AlignItemCaptionsInAllGroups="True">
        <SettingsItemCaptions HorizontalAlign="Center" />
        <SettingsItemHelpTexts HorizontalAlign="Center" />
        <SettingsItems HorizontalAlign="Center" />
        <Items>

            <dx:BootstrapLayoutGroup ColCount="12" Caption="Clonador de Registro">
                <Items>


                    <dx:BootstrapLayoutItem Caption="DIA" ColSpanLg="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">

                                <dx:BootstrapComboBox ID="CBODIASEM2" runat="server">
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
                    <dx:BootstrapLayoutItem Caption="NIVEL" ColSpanLg="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">

                                <dx:BootstrapComboBox runat="server" ID="CBONIBEL2" NullText="Nivel">
                                </dx:BootstrapComboBox>


                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="GRUPO" ColSpanLg="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">

                                <dx:BootstrapComboBox runat="server" ID="CBOGRUPO2" NullText="Grupo">
                                </dx:BootstrapComboBox>

                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>



                    <dx:BootstrapLayoutItem Caption="Busqueda" ColSpanLg="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">


                                <dx:BootstrapButton runat="server" ID="BTNCLON" Text="Buscar" SettingsBootstrap-RenderOption="Primary" OnClick="BTNCLON_Click" AutoPostBack="false" UseSubmitBehavior="false">
                                    <%--                                    <ClientSideEvents Click="ProcessLoginCallback" />--%>
                                </dx:BootstrapButton>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>


                    <dx:BootstrapLayoutItem Caption="VISTA GENERAL " ColSpanLg="12">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <%--<dx:ASPxCallbackPanel ID="CallbackPanelgrid" ClientInstanceName="CallbackPanelgrid" runat="server" OnCallback="CallbackPanel_Callback">
                                <PanelCollection>                                                    OnRowDeleting="OnRowDeleting" OnRowDataBound="OnRowDataBound"
                                    <dx:PanelContent runat="server">--%>
                                <asp:GridView ID="GridView2" CssClass=" container text-center table-responsive dxbs-table table table-bordered" runat="server" OnRowDeleting="GridView2_RowDeleting" OnRowDataBound="GridView2_RowDataBound" AutoGenerateColumns="false">

                                    <Columns>
                                        <%-- row.Cells(0)--%>
                                        <asp:BoundField Visible="false" DataField="IDRUTINA" HeaderText="ID DE RUTINA" />
                                        <%-- row.Cells(1)--%>
                                        <asp:BoundField DataField="dia" HeaderText="DIA" />
                                        <%-- row.Cells(2)--%>
                                        <asp:BoundField DataField="SEMANA" HeaderText="SEMANA" />
                                        <%-- row.Cells(3)--%>
                                        <asp:BoundField DataField="CODIGO_BLOGUE" HeaderText="CODIGO_BLOGUE" />
                                        <%-- row.Cells(4)--%>
                                        <asp:BoundField DataField="bloque" HeaderText="BLOQUE" />
                                        <%-- row.Cells(5)--%>
                                        <asp:BoundField DataField="grupo" HeaderText="GRUPO" />
                                        <%-- row.Cells(6)--%>
                                        <asp:BoundField DataField="nivel" HeaderText="NIVEL" />
                                        <%-- row.Cells(7)--%>
                                        <asp:BoundField DataField="nota_ejercicio" HeaderText="NOTA EJERCICIO" />
                                        <%-- row.Cells(8)--%>
                                        <asp:BoundField DataField="EJERCICIO" HeaderText="CODIGO EJERCICIO" />
                                        <%-- row.Cells(9)--%>
                                        <asp:BoundField DataField="nombreejercicio" HeaderText="EJERCICIO" />
                                        <%-- row.Cells(10)--%>
                                        <asp:BoundField DataField="youtube" HeaderText="VIDEO-ID" />
                                        <%-- row.Cells(11)--%>
                                        <asp:BoundField DataField="repeticion" HeaderText="REPETICIONES" />
                                        <%-- row.Cells(12)--%>
                                        <asp:BoundField DataField="TERMINOUP" HeaderText="TERMINO ARRIBA" />
                                        <%-- row.Cells(13)--%>
                                        <asp:BoundField DataField="TERMINODOWM" HeaderText="TERMINO ABAJO" />
                                        <%--row.Cells(14)--%>
                                        <asp:BoundField  DataField="fecha" HeaderText="FECHA REGISTRO" />

                                        <asp:CommandField ControlStyle-CssClass="btn btn-danger" ShowDeleteButton="True" ButtonType="Button" />
                                    </Columns>

                                    <HeaderStyle BackColor="#3AC0F2" ForeColor="White"></HeaderStyle>
                                </asp:GridView>

                                <%--</dx:PanelContent>
                                </PanelCollection>
                            </dx:ASPxCallbackPanel>--%>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="PARAMETROS PARA COPIADO" ColSpanLg="12">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="DIA" ColSpanLg="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">

                                <dx:BootstrapComboBox ID="cbodiaclon" runat="server">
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


                    <dx:BootstrapLayoutItem Caption="SEMANA" ColSpanLg="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">

                                <dx:BootstrapComboBox runat="server" ID="cbosemanax3" NullText=" ID - Semana">
                                    <ClearButton DisplayMode="OnHover" />

                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>

                    <dx:BootstrapLayoutItem Caption="NIVEL" ColSpanLg="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">

                                <dx:BootstrapComboBox runat="server" ID="cbonivelclon" NullText="Nivel">
                                </dx:BootstrapComboBox>


                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="GRUPO" ColSpanLg="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">

                                <dx:BootstrapComboBox runat="server" ID="cbogrupoclon" NullText="Grupo">
                                </dx:BootstrapComboBox>

                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>








                    <dx:BootstrapLayoutItem Caption="COPIAR" ColSpanLg="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapButton runat="server" ID="BTNCLONARTAB" Text="COPIAR" SettingsBootstrap-RenderOption="Danger" OnClick="BTNCLONARTAB_Click" AutoPostBack="false" UseSubmitBehavior="false">
                                </dx:BootstrapButton>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>


                </Items>
            </dx:BootstrapLayoutGroup>
        </Items>
    </dx:BootstrapFormLayout>

    
 



</asp:Content>
