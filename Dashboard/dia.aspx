<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.master" CodeBehind="dia.aspx.vb" Inherits="Dashboard.dia" %>

<%@ Register Assembly="DevExpress.Web.ASPxHtmlEditor.v22.2, Version=22.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxHtmlEditor" TagPrefix="dx" %>

<%@ Register Assembly="DevExpress.Web.ASPxSpellChecker.v22.2, Version=22.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxSpellChecker" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="Content/jquery-3.2.1.min.js"></script>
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
    <script>
        jQuery(document).ready(function () {


            jQuery('.video-list button').on('click', function () {

                var videoId = jQuery(this).attr('video-id');
                var videoUrl = 'https://www.youtube.com/embed/' + videoId;
                jQuery('#main-play').attr('src', videoUrl);

            });
        });
    </script>
    <style>
        .btn {
            /*display: inline-block;
            padding: 5px 5px;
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
            border: 1px solid transparent;*/
            border-radius: 4px;
        }

        /*.trans {
            opacity: 0.5;
        }

            .trans:hover {
                opacity: 1.0;
            }*/

        .sombra {
            text-shadow: 0 0 0.2em #8F7;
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
        /*  GRID OF THREE  */
        .span_3_of_3 {
            width: 100%;
        }

        .span_2_of_3 {
            width: 66.13%;
        }

        .span_1_of_3 {
            width: 32.26%;
        }

        /*  GO FULL WIDTH BELOW 480 PIXELS */
        @media only screen and (max-width: 480px) {
            .col {
                margin: 1% 0 1% 0%;
            }

            .span_3_of_3, .span_2_of_3, .span_1_of_3 {
                width: 100%;
            }
        }

        .hide {
            display: none !important;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="mainContent" runat="server">
    <div class="container-fluid">
        <div class="row">
            <p class="col-12 demo-content-title">Rutina </p>
        </div>

        <br />

        <div class="card">
            <div runat="server" id="Div1" class="card-header text-center">
                NOTA
            </div>
            <div class="card-body">
                <h5 class="card-title"></h5>

                <dx:BootstrapFormLayout ID="cartanota" runat="server" AlignItemCaptionsInAllGroups="True">
                    <SettingsItemCaptions HorizontalAlign="Center" />
                    <SettingsItemHelpTexts HorizontalAlign="Center" />
                    <SettingsItems HorizontalAlign="Center" />
                    <Items>
                        <dx:BootstrapLayoutItem Name="DiaSemana" Caption="" ColSpanLg="12">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <p runat="server" id="nota" class="card-text"></p>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                    </Items>
                </dx:BootstrapFormLayout>
            </div>
        </div>


        <br />


        <br />


        <div class="card">
            <div runat="server" id="Div2" class="card-header text-center">
                ENTRADA EN CALOR
            </div>
            <div class="card-body">
                <h5 class="card-title"></h5>
                <h5 class="text-center"><%=terminoarriba2%></h5>

                <dx:ASPxCallbackPanel CssClass="container" runat="server" ID="ASPxCallbackPanel2" ClientInstanceName="CallbackPanel" RenderMode="Div">
                    <ClientSideEvents EndCallback="OnEndCallback"></ClientSideEvents>
                    <PanelCollection>
                        <dx:PanelContent ID="PanelContent1" runat="server">

                            <asp:Repeater runat="server" ID="ENTRADA_Repeater">
                                <ItemTemplate>
                                    <dx:BootstrapFormLayout ID="DIVentrada" CssClasses-Control="container  trans" runat="server" LayoutType="Vertical">
                                        <SettingsItemCaptions HorizontalAlign="Center" />
                                        <SettingsItemHelpTexts HorizontalAlign="Center" />
                                        <SettingsItems HorizontalAlign="Center" />
                                        <Items>

                                            <dx:BootstrapLayoutItem Name="DIVentrada11" Caption="Termino" ColSpanLg="4">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <asp:Label runat="server" ID="nota" class="card-text sombra" Text='<%# Eval("nota_ejercicio") %>' />

                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>
                                            <dx:BootstrapLayoutItem Name="DIVentrada12" Caption="Ejercicio" ColSpanLg="4" ColSpanMd="6">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <asp:Label runat="server" ID="Label3" class="card-text h5" Text='<%# Eval("ejercicio") %>' />

                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>
                                            <dx:BootstrapLayoutItem Name="DIVentrada13" Caption="Vídeo" ColSpanLg="4" ColSpanMd="6">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <div class="video-list">
                                                            <button type="button" class="btn btn-default btn-lg" video-id='<%# Eval("youtube") %>' runat="server" id="YOU1" onclick="entradaPOP1.Show();">
                                                                <i class="fab fa-searchengin"></i>
                                                            </button>
                                                        </div>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>
                                        </Items>
                                    </dx:BootstrapFormLayout>
                                </ItemTemplate>
                            </asp:Repeater>
                            <h5 class="text-center"><%=terminoabajo2%></h5>

                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>

            </div>

        </div>
        <br />
        <br />
        <div class="card">
            <div runat="server" id="Div3" class="card-header text-center">
                CALENTAMIENTO GENERAL
            </div>
            <div class="card-body">
                <h5 class="card-title"></h5>
                <h5 class="text-center"><%=terminoarriba3%></h5>

                <dx:ASPxCallbackPanel CssClass="container" runat="server" ID="ASPxCallbackPanel1" ClientInstanceName="CallbackPanel" RenderMode="Div">
                    <ClientSideEvents EndCallback="OnEndCallback"></ClientSideEvents>
                    <PanelCollection>
                        <dx:PanelContent ID="PanelContent2" runat="server">
                            <asp:Repeater runat="server" ID="CALENTAMIENTO_Repeater">
                                <ItemTemplate>
                                    <dx:BootstrapFormLayout ID="DIVentrada" CssClasses-Control="container  trans" runat="server" LayoutType="Vertical">
                                        <SettingsItemCaptions HorizontalAlign="Center" />
                                        <SettingsItemHelpTexts HorizontalAlign="Center" />
                                        <SettingsItems HorizontalAlign="Center" />
                                        <Items>

                                            <dx:BootstrapLayoutItem Name="DIVentrada11" Caption="Termino" ColSpanLg="4">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <asp:Label runat="server" ID="nota" class="card-text sombra" Text='<%# Eval("nota_ejercicio") %>' />

                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>
                                            <dx:BootstrapLayoutItem Name="DIVentrada12" Caption="Ejercicio" ColSpanLg="4" ColSpanMd="6">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <asp:Label runat="server" ID="Label3" class="card-text h5" Text='<%# Eval("ejercicio") %>' />

                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>
                                            <dx:BootstrapLayoutItem Name="DIVentrada13" Caption="Vídeo" ColSpanLg="4" ColSpanMd="6">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <div class="video-list">
                                                            <button type="button" class="btn btn-default btn-lg" video-id='<%# Eval("youtube") %>' runat="server" id="YOU1" onclick="entradaPOP1.Show();">
                                                                <i class="fab fa-searchengin"></i>
                                                            </button>
                                                        </div>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>
                                        </Items>
                                    </dx:BootstrapFormLayout>
                                </ItemTemplate>
                            </asp:Repeater>
                            <h5 class="text-center"><%=terminoabajo3%></h5>

                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>

            </div>

        </div>
        <br />
        <br />
        <div class="card">
            <div runat="server" id="Div4" class="card-header text-center">
                BLOQUE ESPECIFICO
            </div>
            <div class="card-body">
                <h5 class="card-title"></h5>

                <h5 class="text-center"><%=terminoarriba%></h5>

                <dx:ASPxCallbackPanel CssClass="container" runat="server" ID="ASPxCallbackPanel3" ClientInstanceName="CallbackPanel" RenderMode="Div">
                    <ClientSideEvents EndCallback="OnEndCallback"></ClientSideEvents>
                    <PanelCollection>
                        <dx:PanelContent ID="PanelContent3" runat="server">
                            <asp:Repeater runat="server" ID="ESPECIFICOR_epeater">
                                <ItemTemplate>

                                    <dx:BootstrapFormLayout ID="DIVentrada" CssClasses-Control="container  trans" runat="server" LayoutType="Vertical">
                                        <SettingsItemCaptions HorizontalAlign="Center" />
                                        <SettingsItemHelpTexts HorizontalAlign="Center" />
                                        <SettingsItems HorizontalAlign="Center" />
                                        <Items>

                                            <dx:BootstrapLayoutItem Name="DIVentrada11" Caption="Termino" ColSpanLg="4">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <asp:Label runat="server" ID="Label6" class="card-text sombra" Text='<%# Eval("nota_ejercicio") %>' />

                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>
                                            <dx:BootstrapLayoutItem Name="DIVentrada12" Caption="Ejercicio" ColSpanLg="4" ColSpanMd="6">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <asp:Label ID="Label2" runat="server" Text="("></asp:Label>
                                                        <asp:Label runat="server" ID="Label1" class="card-text sombra" Text='<%# Eval("REPETICION") %>' />
                                                        <asp:Label ID="Label4" runat="server" Text=")"></asp:Label>
                                                        <asp:Label runat="server" ID="Label7" class="card-text h5" Text='<%# Eval("ejercicio") %>' />

                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>
                                            <dx:BootstrapLayoutItem Name="DIVentrada13" Caption="Vídeo" ColSpanLg="4" ColSpanMd="6">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <div class="video-list">
                                                            <button type="button" class="btn btn-default btn-lg" video-id='<%# Eval("youtube") %>' runat="server" id="Button1" onclick="entradaPOP1.Show();">
                                                                <i class="fab fa-searchengin"></i>
                                                            </button>
                                                        </div>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>

                                        </Items>
                                    </dx:BootstrapFormLayout>
                                </ItemTemplate>
                            </asp:Repeater>

                            <h5 class="text-center"><%=terminoabajo%></h5>

                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>

            </div>

        </div>
        <br />
        <br />
        <div class="card <%=hide5 %>">
            <div runat="server" id="Div6" class="card-header text-center">
                BLOQUE HIPERTROFIA
            </div>
            <div class="card-body">
                <h5 class="card-title"></h5>

                <h5 class="text-center"><%=terminoarriba4%></h5>
                <dx:ASPxCallbackPanel CssClass="container" runat="server" ID="ASPxCallbackPanel5" ClientInstanceName="CallbackPanel" RenderMode="Div">
                    <ClientSideEvents EndCallback="OnEndCallback"></ClientSideEvents>
                    <PanelCollection>
                        <dx:PanelContent ID="PanelContent5" runat="server">
                            <asp:Repeater runat="server" ID="HIPERTROFIA_Repeater">
                                <ItemTemplate>
                                    <dx:BootstrapFormLayout ID="DIVentrada" CssClasses-Control="container  trans" runat="server" LayoutType="Vertical">
                                        <SettingsItemCaptions HorizontalAlign="Center" />
                                        <SettingsItemHelpTexts HorizontalAlign="Center" />
                                        <SettingsItems HorizontalAlign="Center" />
                                        <Items>

                                            <dx:BootstrapLayoutItem Name="DIVentrada11" Caption="Termino" ColSpanLg="4">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <asp:Label runat="server" ID="Label6" class="card-text sombra" Text='<%# Eval("nota_ejercicio") %>' />

                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>
                                            <dx:BootstrapLayoutItem Name="DIVentrada12" Caption="Ejercicio" ColSpanLg="4" ColSpanMd="6">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <asp:Label ID="Label2" runat="server" Text="("></asp:Label>
                                                        <asp:Label runat="server" ID="Label1" class=" card-text sombra" Text='<%# Eval("REPETICION") %>' />
                                                        <asp:Label ID="Label4" runat="server" Text=")"></asp:Label>
                                                        <asp:Label runat="server" ID="Label7" class="card-text h5" Text='<%# Eval("ejercicio") %>' />

                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>
                                            <dx:BootstrapLayoutItem Name="DIVentrada13" Caption="Vídeo" ColSpanLg="4" ColSpanMd="6">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <div class="video-list">
                                                            <button type="button" class="btn btn-default btn-lg" video-id='<%# Eval("youtube") %>' runat="server" id="Button1" onclick="entradaPOP1.Show();">
                                                                <i class="fab fa-searchengin"></i>
                                                            </button>
                                                        </div>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>

                                        </Items>
                                    </dx:BootstrapFormLayout>
                                </ItemTemplate>
                            </asp:Repeater>
                            <h5 class="text-center"><%=terminoabajo4%></h5>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>

            </div>

        </div>
        <br />
        <br />
        <div class="card ">
            <div runat="server" id="Div5" class="card-header text-center">
                BLOQUE PRINCIPAL
            </div>
            <div class="card-body">
                <h5 class="card-title"></h5>

                <h5 class="text-center"><%=terminoarriba4%></h5>
                <dx:ASPxCallbackPanel CssClass="container" runat="server" ID="ASPxCallbackPanel4" ClientInstanceName="CallbackPanel" RenderMode="Div">
                    <ClientSideEvents EndCallback="OnEndCallback"></ClientSideEvents>
                    <PanelCollection>
                        <dx:PanelContent ID="PanelContent4" runat="server">
                            <asp:Repeater runat="server" ID="PRINCIPAxL_Repeater">
                                <ItemTemplate>
                                    <dx:BootstrapFormLayout ID="DIVentrada" CssClasses-Control="container  trans" runat="server" LayoutType="Vertical">
                                        <SettingsItemCaptions HorizontalAlign="Center" />
                                        <SettingsItemHelpTexts HorizontalAlign="Center" />
                                        <SettingsItems HorizontalAlign="Center" />
                                        <Items>

                                            <dx:BootstrapLayoutItem Name="DIVentrada11" Caption="Termino" ColSpanLg="4">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <asp:Label runat="server" ID="Label6" class="card-text sombra" Text='<%# Eval("nota_ejercicio") %>' />

                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>
                                            <dx:BootstrapLayoutItem Name="DIVentrada12" Caption="Ejercicio" ColSpanLg="4" ColSpanMd="6">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <asp:Label ID="Label2" runat="server" Text="("></asp:Label>
                                                        <asp:Label runat="server" ID="Label1" class=" card-text sombra" Text='<%# Eval("REPETICION") %>' />
                                                        <asp:Label ID="Label4" runat="server" Text=")"></asp:Label>
                                                        <asp:Label runat="server" ID="Label7" class="card-text h5" Text='<%# Eval("ejercicio") %>' />

                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>
                                            <dx:BootstrapLayoutItem Name="DIVentrada13" Caption="Vídeo" ColSpanLg="4" ColSpanMd="6">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <div class="video-list">
                                                            <button type="button" class="btn btn-default btn-lg" video-id='<%# Eval("youtube") %>' runat="server" id="Button1" onclick="entradaPOP1.Show();">
                                                                <i class="fab fa-searchengin"></i>
                                                            </button>
                                                        </div>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>

                                        </Items>
                                    </dx:BootstrapFormLayout>
                                </ItemTemplate>
                            </asp:Repeater>
                            <h5 class="text-center"><%=terminoabajo4%></h5>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>

            </div>

        </div>
        <br />
        <br />
        <div class="card  <%=hide6 %>">
            <div runat="server" id="Div7" class="card-header text-center">
                DESAFIO
            </div>
            <div class="card-body">
                <h5 class="card-title"></h5>

                <h5 class="text-center"><%=terminoarriba5%></h5>
                <dx:ASPxCallbackPanel CssClass="container" runat="server" ID="ASPxCallbackPanel6" ClientInstanceName="CallbackPanel" RenderMode="Div">
                    <ClientSideEvents EndCallback="OnEndCallback"></ClientSideEvents>
                    <PanelCollection>
                        <dx:PanelContent ID="PanelContent6" runat="server">
                            <asp:Repeater runat="server" ID="DESAFIO_Repeater">
                                <ItemTemplate>
                                    <dx:BootstrapFormLayout ID="DIVentrada" CssClasses-Control="container  trans" runat="server" LayoutType="Vertical">
                                        <SettingsItemCaptions HorizontalAlign="Center" />
                                        <SettingsItemHelpTexts HorizontalAlign="Center" />
                                        <SettingsItems HorizontalAlign="Center" />
                                        <Items>

                                            <dx:BootstrapLayoutItem Name="DIVentrada11" Caption="Termino" ColSpanLg="4">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <asp:Label runat="server" ID="Label6" class="card-text sombra" Text='<%# Eval("nota_ejercicio") %>' />

                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>
                                            <dx:BootstrapLayoutItem Name="DIVentrada12" Caption="Ejercicio" ColSpanLg="4" ColSpanMd="6">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <asp:Label ID="Label2" runat="server" Text="("></asp:Label>
                                                        <asp:Label runat="server" ID="Label1" class=" card-text sombra" Text='<%# Eval("REPETICION") %>' />
                                                        <asp:Label ID="Label4" runat="server" Text=")"></asp:Label>
                                                        <asp:Label runat="server" ID="Label7" class="card-text h5" Text='<%# Eval("ejercicio") %>' />

                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>
                                            <dx:BootstrapLayoutItem Name="DIVentrada13" Caption="Vídeo" ColSpanLg="4" ColSpanMd="6">
                                                <ContentCollection>
                                                    <dx:ContentControl runat="server">
                                                        <div class="video-list">
                                                            <button type="button" class="btn btn-default btn-lg" video-id='<%# Eval("youtube") %>' runat="server" id="Button1" onclick="entradaPOP1.Show();">
                                                                <i class="fab fa-searchengin"></i>
                                                            </button>
                                                        </div>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:BootstrapLayoutItem>

                                        </Items>
                                    </dx:BootstrapFormLayout>
                                </ItemTemplate>
                            </asp:Repeater>
                            <h5 class="text-center"><%=terminoabajo5%></h5>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>

            </div>

        </div>
        <%--<-- modal de youtube -->--%>

        <dx:ASPxPopupControl CssClass="  " ID="entradaPOP1" runat="server" Modal="true" HeaderText="Ejemplo de Ejercicio"
            PopupElementID="body" ClientInstanceName="entradaPOP1" CloseAction="CloseButton" PopupAction="None"
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" AllowDragging="True" Theme="iOS">
            <ContentCollection>
                <dx:PopupControlContentControl runat="server">

                    <iframe id="main-play" width="300" height="225" src="https://www.youtube.com/embed/" frameborder="0" allow="accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>

                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>


        <br />
    </div>

</asp:Content>
