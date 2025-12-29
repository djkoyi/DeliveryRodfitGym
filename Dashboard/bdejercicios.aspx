<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.master" CodeBehind="bdejercicios.aspx.vb" Inherits="Dashboard.bdejercicios" %>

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
        function popYouTubeId(buttonid) {
            var youTubeUrl = document.getElementById('test').value;
            var youTubeId;
            var regExp = /^.*(youtu.be\/|v\/|u\/\w\/|embed\/|watch\?v=|\&v=)([^#\&\?]*).*/;
            var match = youTubeUrl.match(regExp);
            if (match && match[2].length == 11) {
                youTubeId = match[2];
            } else {
                youTubeId = 'no video found';
            }
            $('#myId').html(youTubeId);
        }
        var buttonid;
        $('.videobutton').click(function () {
            buttonid = '#' + $(this).attr('id');
            popYouTubeId(buttonid);
        });

        function myFunction() {
            return false;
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
                <dx:BootstrapTextBox ID="txtidrutina" NullText="ID DE RUTINA" runat="server"></dx:BootstrapTextBox>

                <div class="input-group-append">

                    <dx:BootstrapButton runat="server" CausesValidation="False" UseSubmitBehavior="false" AutoPostBack="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                        <CssClasses Icon="fa fa-search" />
                        <SettingsBootstrap RenderOption="Secondary" Sizing="Normal" />
                    </dx:BootstrapButton>


                </div>
            </div>

        </div>
        <div class="text-left"></div>

        <button runat="server" id="Newregist" type="button" class="btn  btn-success bttn-circle bttn-xl">
            <i class="fa fa-mailbox"></i>
        </button>
        <button type="button" class="btn  btn-danger bttn-circle bttn-xl" runat="server" id="youtubecut" onclick="entradaPOP1.Show();">
            <i class="fa   fa-network-wired"></i>
        </button>
      
               <dx:ASPxPopupControl CssClass="  " ID="ASPxPopupControl1" runat="server" Modal="true" HeaderText="Rutinas"
            PopupElementID="body" ClientInstanceName="entradaPOP1" CloseAction="CloseButton" PopupAction="None"
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" AllowDragging="True" Theme="iOS">
            <ContentCollection>
                <dx:PopupControlContentControl runat="server">
                    <%--                    <dx:BootstrapComboBox ID="diaSelect" ClientInstanceName="diaSelect" runat="server"></dx:BootstrapComboBox>--%>

                    <dx:BootstrapGridView ID="BootstrapGridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1">
                        <SettingsPopup>
                            <HeaderFilter MinHeight="140px"></HeaderFilter>
                        </SettingsPopup>
                        <SettingsSearchPanel Visible="true" ShowApplyButton="true" />
                        <Settings ShowHeaderFilterButton="true" />
                        <Columns>
                            <dx:BootstrapGridViewTextColumn FieldName="ID - Rutina" VisibleIndex="0">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn FieldName="dia" VisibleIndex="1">
                            </dx:BootstrapGridViewTextColumn>
                   
                            <dx:BootstrapGridViewTextColumn FieldName="bloque" VisibleIndex="2">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn FieldName="nota_dia" VisibleIndex="3">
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

         <asp:label id="Message" runat="server"/>

        <dx:BootstrapFormLayout ID="BootstrapFormLayout2" runat="server" LayoutType="Vertical" AlignItemCaptionsInAllGroups="True">
            <SettingsItemCaptions HorizontalAlign="Center" />
            <SettingsItemHelpTexts HorizontalAlign="Center" />
            <SettingsItems HorizontalAlign="Center" />
            <Items>
                <dx:BootstrapLayoutGroup ColCount="12" Caption="Herramientas" >
                    <Items>
                        <dx:BootstrapLayoutItem Caption="Guardar" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapButton runat="server" OnClick="Guardar_Click" CausesValidation="False" UseSubmitBehavior="false" ClientSideEvents-Click="myFunction(); return false;" AutoPostBack="false"  SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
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
                                    <dx:BootstrapButton runat="server" CausesValidation="False" UseSubmitBehavior="false"   AutoPostBack="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                                        <CssClasses Icon="fa fa-edit" />
                                        <SettingsBootstrap RenderOption="Warning" Sizing="Large" />
                                    </dx:BootstrapButton>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="eliminar" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapButton runat="server" CausesValidation="False" UseSubmitBehavior="false"  AutoPostBack="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                                        <CssClasses Icon="fa fa-trash" />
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
                <dx:BootstrapLayoutGroup ColCount="12" Caption="Registro" >
                    <Items>

                  
                    
                        <dx:BootstrapLayoutItem Caption="ID DE EJERCICO" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <asp:Label ID="txtRUID" runat="server" Text="Label"></asp:Label>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>


                        <dx:BootstrapLayoutItem Caption="Nombre de Ejercicio" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox runat="server" ID="txtentradacalor" NullText="Nombre de Ejercicio">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
           
                        <dx:BootstrapLayoutItem Caption="ID YOUTUBE" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">


                                    <dx:BootstrapTextBox runat="server" ID="link1"  ClientInstanceName="link1" >
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>



                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>



                    </Items>
                </dx:BootstrapLayoutGroup>
            </Items>
        </dx:BootstrapFormLayout>
        <br />


        <dx:ASPxPopupControl CssClass="  " ID="entradaPOP1" runat="server" Modal="true" HeaderText="Youtube ID"
            PopupElementID="body" ClientInstanceName="entradaPOP1" CloseAction="CloseButton" PopupAction="None"
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" AllowDragging="True" Theme="iOS">
            <ContentCollection>
                <dx:PopupControlContentControl runat="server">

                    <div>
                        Link de YouTube:
            <input class="form-control" id="num1" type="text" />
                        Recortar:
            <input id="resultado" class="form-control" style="color: green;" type="text" />
                        <br />
                        <br />
                        <input type="button" class="btn btn-success text-center" value="generar" onclick="operaciones('link'); return false;" /><br />

                        <br />
                        <br />

                        <input type="checkbox" name="opt1" id="opt1" value="Y1" onclick="check1()" />
                        Video ID                  
                        <br>
                        <br />
                        <br />
                    </div>
                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>
        <script>
            function operaciones(op) {
                var ops = {
                    link: function sumarNumeros(n1) {
                        const regExp = /^.*(youtu.be\/|v\/|u\/\w\/|embed\/|watch\?v=|&v=)([^#&?]*).*/;
                        const match = n1.match(regExp);
                        return (match && match[2].length === 11)
                          ? match[2]
                          : null;
                    },
                };
                var num1 = document.getElementById("num1").value;
                switch (op) {
                    case 'link':
                        var resultado = ops.link(num1);
                        document.getElementById('resultado').value = resultado
                        break;
                }

            }
            a = 1;
      
            function check1() {
                resultado
                document.getElementById("num1").value = "";

                o = document.getElementById('opt1');
                if (o.value == 'Y1') {
                    a++;
                    if (a % 2 == 0)
                        document.getElementById("mainContent_BootstrapFormLayout1_link1_I").value = document.getElementById("resultado").value;
                    
                    else
                        document.getElementById("mainContent_BootstrapFormLayout1_link1_I").value = "";
                }
                document.getElementById("resultado").value = "";

            }

        </script>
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
    </div>

</asp:Content>
