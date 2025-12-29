<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.master" CodeBehind="administracion.aspx.vb" Inherits="Dashboard.administracion" %>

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

                    <dx:BootstrapButton runat="server" CausesValidation="False" UseSubmitBehavior="false" AutoPostBack="false" OnClick="buscar_Click" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                        <CssClasses Icon="fa fa-search" />
                        <SettingsBootstrap RenderOption="Secondary" Sizing="Normal" />
                    </dx:BootstrapButton>


                </div>
            </div>

        </div>
        <div class="text-left"></div>

        <button runat="server" id="Newregist" type="button" class="btn btn-info bttn-circle bttn-xl">
            <i class="fa fa-plus"></i>
        </button>
        <button type="button" class="btn btn-info bttn-circle bttn-xl" runat="server" id="youtubecut" onclick="entradaPOP1.Show();">
            <i class="fa fa-lamp"></i>
        </button>
          <button type="button" class="btn btn-info bttn-circle bttn-xl" runat="server" id="Button2" onclick="entradaPOP1.Show();">
            <i class="fa fa-lamp"></i>
        </button>
        <button type="button" class="btn btn-info bttn-circle bttn-xl" runat="server" id="Button1" onclick="entradaPOP2.Show();">
            <i class="fa fa-lamp"></i>
        </button>
        <dx:ASPxPopupControl CssClass="  " ID="entradaPOP2" runat="server" Modal="true" HeaderText="Rutinas"
            PopupElementID="body" ClientInstanceName="entradaPOP2" CloseAction="CloseButton" PopupAction="None"
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" AllowDragging="True" Theme="iOS">
            <ContentCollection>
                <dx:PopupControlContentControl runat="server">
                    <%--                    <dx:BootstrapComboBox ID="diaSelect" ClientInstanceName="diaSelect" runat="server"></dx:BootstrapComboBox>--%>

                    <dx:BootstrapGridView ID="BootstrapGridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" KeyFieldName="id">
                        <SettingsPopup>
                            <HeaderFilter MinHeight="140px"></HeaderFilter>
                        </SettingsPopup>
                        <SettingsSearchPanel Visible="true" ShowApplyButton="true" />
                        <Settings ShowHeaderFilterButton="true" />
                        <Columns>
                            <dx:BootstrapGridViewTextColumn FieldName="id" VisibleIndex="0" ReadOnly="True">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn FieldName="dia" VisibleIndex="1">
                            </dx:BootstrapGridViewTextColumn>

                            <dx:BootstrapGridViewTextColumn FieldName="nivel" VisibleIndex="4">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn FieldName="grupo" VisibleIndex="5">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn Visible="false" FieldName="notaentrada" VisibleIndex="6">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn FieldName="entrada" VisibleIndex="7">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn Visible="false" FieldName="URLentrada" VisibleIndex="8">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn Visible="false" FieldName="notacalentamiento" VisibleIndex="9">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn FieldName="calentamiento" VisibleIndex="10">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn Visible="false" FieldName="URLcalentamiento" VisibleIndex="11">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn Visible="false" FieldName="notaespecifico" VisibleIndex="12">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn FieldName="especifico" VisibleIndex="13">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn Visible="false" FieldName="URLespecifico" VisibleIndex="14">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn Visible="false" FieldName="notaprincipal" VisibleIndex="15">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn FieldName="principal" VisibleIndex="16">
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewTextColumn Visible="false" FieldName="URLprincipal" VisibleIndex="17">
                            </dx:BootstrapGridViewTextColumn>
                        </Columns>
                    </dx:BootstrapGridView>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:rodfitgymConnectionString %>" SelectCommand="sp_Consulta_RUTINA_GENERAL" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>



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
                                    <dx:BootstrapButton runat="server" CausesValidation="False" UseSubmitBehavior="false" AutoPostBack="false" SettingsBootstrap-RenderOption="Secondary" OnClick="GUARDAR_Click" Badge-IconCssClass="">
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
                                    <dx:BootstrapButton runat="server" CausesValidation="False" UseSubmitBehavior="false" OnClick="Editar_Click" AutoPostBack="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
                                        <CssClasses Icon="fa fa-edit" />
                                        <SettingsBootstrap RenderOption="Warning" Sizing="Large" />
                                    </dx:BootstrapButton>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="eliminar" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapButton runat="server" CausesValidation="False" UseSubmitBehavior="false" AutoPostBack="false" SettingsBootstrap-RenderOption="Secondary" Badge-IconCssClass="">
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
                <dx:BootstrapLayoutGroup ColCount="12" Caption="Registro">
                    <Items>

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


                        <dx:BootstrapLayoutItem Caption="Día Inicio" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapDateEdit ID="CheckInDate" runat="server">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapDateEdit>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Día Fin" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapDateEdit ID="CheckOutDate" runat="server">
                                        <DateRangeSettings CalendarColumnCount="1" MinDayCount="1" StartDateEditID="CheckInDate" />
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapDateEdit>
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


                        <dx:BootstrapLayoutItem Caption="Entrada en calor" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox runat="server" ID="txtentradacalor" NullText="Entrada en calor">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Entrada en calor Nota Repeticiones" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox runat="server" ID="txtentradacalorNota" NullText="Entrada en calor Nota Repeticiones">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Entrada en calor URL YOUTUBE" ColSpanLg="4">
                            <ContentCollection>
                                <dx:ContentControl runat="server">


                                    <dx:BootstrapTextBox runat="server" ID="link1" ClientInstanceName="link1">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>



                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>


                        <dx:BootstrapLayoutItem Caption="Calentamiento general" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox runat="server" ID="txtcalentamiento" NullText="Calentamiento general">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Calentamiento general Nota Repeticiones" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox runat="server" ID="txtcalentamientoNta" NullText="Calentamiento general Nota Repeticiones">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Calentamiento general URL YOUTUBE" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">


                                    <dx:BootstrapTextBox runat="server" ID="link2" ClientInstanceName="link2">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>



                        <dx:BootstrapLayoutItem Caption="Bloque especifico" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox runat="server" ID="txtespecifico" NullText="Bloque especifico">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Bloque especifico Nota Repeticiones" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox runat="server" ID="txtespecificoNota" NullText="Bloque especifico Nota Repeticiones">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Bloque especifico URL YOUTUBE" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">


                                    <dx:BootstrapTextBox runat="server" ID="link3" ClientInstanceName="link3">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>


                        <dx:BootstrapLayoutItem Caption="Bloque Principal" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox runat="server" ID="txtprincipal" NullText="Bloque Principal">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Bloque Principal Nota Repeticiones" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapTextBox runat="server" ID="txtprincipalNota" NullText="Bloque Principal Nota Repeticiones">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>


                        <dx:BootstrapLayoutItem Caption="Bloque Principal URL YOUTUBE" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl runat="server">



                                    <dx:BootstrapTextBox runat="server" ID="link4" ClientInstanceName="link4" Name="link4">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapTextBox>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>



                        <dx:BootstrapLayoutItem Caption="Nota Del Día" ColSpanLg="12" ColSpanMd="12">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <dx:BootstrapMemo runat="server" ID="txtdianota" HelpText="Nota Diaria">
                                        <ValidationSettings ValidationGroup="Validation">
                                            <RequiredField IsRequired="true" ErrorText="es Requerido" />
                                        </ValidationSettings>
                                    </dx:BootstrapMemo>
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
                        Entrada en calor
                        <br>
                        <input type="checkbox" name="opt2" id="opt2" value="Y2" onclick="check2()" />
                        Calentamiento general
                        <br>
                        <input type="checkbox" name="opt3" id="opt3" value="Y3" onclick="check3()" />
                        Bloque especifico
                      <br>
                        <input type="checkbox" name="opt4" id="opt4" value="Y4" onclick="check4()" />
                        Bloque Principal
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
            b = 1;
            c = 1;
            d = 1;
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
            function check2() {
                document.getElementById("num1").value = "";
                o = document.getElementById('opt2');
                if (o.value == 'Y2') {
                    b++;
                    if (b % 2 == 0)
                        document.getElementById("mainContent_BootstrapFormLayout1_link2_I").value = document.getElementById("resultado").value;
                    else
                        document.getElementById("mainContent_BootstrapFormLayout1_link2_I").value = "";

                }
                document.getElementById("resultado").value = "";

            }
            function check3() {
                document.getElementById("num1").value = "";
                o = document.getElementById('opt3');
                if (o.value == 'Y3') {
                    c++;
                    if (c % 2 == 0)
                        document.getElementById("mainContent_BootstrapFormLayout1_link3_I>").value = document.getElementById("resultado").value;
                    else
                        document.getElementById("mainContent_BootstrapFormLayout1_link3_I").value = "";
                }
                document.getElementById("resultado").value = "";

            }
            function check4() {
                document.getElementById("num1").value = "";
                o = document.getElementById('opt4');
                if (o.value == 'Y4') {
                    d++;
                    if (d % 2 == 0)
                        document.getElementsByName("mainContent_BootstrapFormLayout1_link4_I").value = document.getElementById("resultado").value;
                    else
                        document.getElementById("mainContent_BootstrapFormLayout1_link4_I").value = "";
                }
                document.getElementById("resultado").value = "";

            }

        </script>
    </div>

</asp:Content>
