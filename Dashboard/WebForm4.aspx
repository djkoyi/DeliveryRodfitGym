<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.master" CodeBehind="WebForm4.aspx.vb" Inherits="Dashboard.WebForm4" %>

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
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="mainContent" runat="server">
    <div class="container-fluid">
        <div class="row">
            <p class="col-12 demo-content-title">Rutina </p>
        </div>

        <br />
        <dx:BootstrapFormLayout ID="cartanota" CssClasses-Control="card" runat="server" LayoutType="Vertical" AlignItemCaptionsInAllGroups="True">
            <SettingsItemCaptions HorizontalAlign="Center" />
            <SettingsItemHelpTexts HorizontalAlign="Center" />
            <SettingsItems HorizontalAlign="Center" />

            <Items>

                
          
                        <dx:BootstrapLayoutItem  Name="DiaSemana" Caption="" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <p runat="server" id="nota" class="card-text"></p>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
             
            </Items>
        </dx:BootstrapFormLayout>




        <br />
        

        <br />


        <div class="card">
            <div runat="server" id="Div2" class="card-header text-center">
                CALENTAMIENTO GENERAL
            </div>
            <div class="card-body">
                <h5 class="card-title"></h5>
 

                <dx:ASPxCallbackPanel CssClass="container" runat="server" ID="ASPxCallbackPanel2" ClientInstanceName="CallbackPanel" RenderMode="Div">
                    <ClientSideEvents EndCallback="OnEndCallback"></ClientSideEvents>
                    <PanelCollection>
                        <dx:PanelContent ID="PanelContent1" runat="server">
                            <asp:Repeater runat="server" ID="Repeater2">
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
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>

            </div>

        </div>


        <br />



        <br />



        <br />



        <%--<-- modal de youtube -->--%>

        <dx:ASPxPopupControl CssClass="  " ID="entradaPOP1" runat="server" Modal="true" HeaderText="Ejemplo de Ejercicio"
            PopupElementID="body" ClientInstanceName="entradaPOP1" CloseAction="CloseButton" PopupAction="None"
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" AllowDragging="True" Theme="iOS">
            <ContentCollection>
                <dx:PopupControlContentControl runat="server">

                    <iframe id="main-play" width="300" height="225" src="https://www.youtube.com/embed/uTcj2v85y34" frameborder="0" allow="accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>

                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>


        <br />
    </div>

</asp:Content>
