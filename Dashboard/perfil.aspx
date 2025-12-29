<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.master" CodeBehind="perfil.aspx.vb" Inherits="Dashboard.perfil" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="mainContent" runat="server">

    <script type="text/javascript">
        $(document).ready(function () {
            //variables
            var pass1 = $('#<%=Contraseña.ClientID%>');
            var pass2 = $('#<%=RepetirContraseña.ClientID%>');
            var confirmacion = "Las contraseñas si coinciden";
            var longitud = "La contraseña debe estar formada entre 6-10 carácteres (ambos inclusive)";
            var negacion = "No coinciden las contraseñas";
            var vacio = "La contraseña no puede estar vacía";
            //oculto por defecto el elemento span
            var span = $('<span></span>').insertAfter(pass2);
            span.hide();
            //función que comprueba las dos contraseñas
            function coincidePassword() {
                var valor1 = pass1.val();
                var valor2 = pass2.val();
                //muestro el span
                span.show().removeClass();
                //condiciones dentro de la función
                if (valor1 != valor2) {
                    span.text(negacion).addClass('negacion');
                }
                if (valor1.length == 0 || valor1 == "") {
                    span.text(vacio).addClass('negacion');
                }
                if (valor1.length < 6 || valor1.length > 10) {
                    span.text(longitud).addClass('negacion');
                }
                if (valor1.length != 0 && valor1 == valor2) {
                    span.text(confirmacion).removeClass("negacion").addClass('confirmacion');
                }
            }
            //ejecuto la función al soltar la tecla
            pass2.keyup(function () {
                coincidePassword();
            });
        });
    </script>
    <script type="text/javascript">
        document.addEventListener('DOMContentLoaded', function () {
            var elems = document.querySelectorAll('.modal');
            var instances = M.Modal.init(elems, options);
        });

        // Or with jQuery

        $(document).ready(function () {
            $('.modal').modal();
        });

    </script>


    <script type="text/javascript">
        function EnableControl() {
            var txtBox1 = document.getElementById('<%=Contraseña.ClientID %>');
            var txtBox = document.getElementById('<%=RepetirContraseña.ClientID %>');
            var checkbox = document.getElementById('<%= CheckBox1.ClientID %>');

            if (checkbox.checked) {
                txtBox1.removeAttribute('disabled');
                txtBox.removeAttribute('disabled');
            } else {
                txtBox1.disabled = true;
                txtBox.disabled = true;
            }
        }
    </script>

    <script type="text/javascript">
        function onUploadControlFileUploadComplete(s, e) {
            if (e.isValid)
                document.getElementById("uploadedImage").src = "/UploadControl/UploadImages/" + e.callbackData;
            document.getElementById('<%= ImagenPER.ClientID %>').src = "/UploadControl/UploadImages/" + e.callbackData;

            setElementVisible("uploadedImage", e.isValid);
        }
        function onImageLoad() {
            var externalDropZone = document.getElementById("externalDropZone");
            var uploadedImage = document.getElementById("uploadedImage");
            uploadedImage.style.left = (externalDropZone.clientWidth - uploadedImage.width) / 2 + "px";
            uploadedImage.style.top = (externalDropZone.clientHeight - uploadedImage.height) / 2 + "px";
            setElementVisible("dragZone", false);
        }
        function setElementVisible(elementId, visible) {
            document.getElementById(elementId).className = visible ? "" : "hidden";
        }
    </script>


    <style>
        .contenedor3 {
            display: flex;
            align-items: center;
        }

        .contenido3 {
            margin: 0 auto; /*
    </style>

    <div class="container">
        <div class=" form-signin">
            <div class="row">
                <p class="col-12 demo-content-title">Perfil</p>
            </div>
            <div class="card  card-body">

                <div class="card-header">
                    información personal del usuario
                </div>
                <div class="row mb-3">
                    <div class="col">
                        <div>
                            <div>
                                <div>
                                    <div class="panel panel-primary">
                                        <div class=" col-md-9 col-lg-9 hidden-xs hidden-sm" style="left: 0px; top: 0px">
                                            <br />
                                            <div class=" text-center">
                                                <%--<img class=" img-thumbnail   " id="Image"  width="150" height="150" src="https://lh5.googleusercontent.com/-b0-k99FZlyE/AAAAAAAAAAI/AAAAAAAAAAA/eu7opA4byxI/photo.jpg?sz=50"  alt="" onload="onImageLoad()">--%>
                                                <dx:ASPxImage Width="150" Height="150" ID="ImagenPER" CssClass=" img-thumbnail" ImageUrl="" runat="server" ShowLoadingImage="true"></dx:ASPxImage>
                                            </div>

                                            <strong runat="server" id="UsuarioL"></strong>
                                            <br>
                                            <table class="table table-user-information">
                                                <tbody>
                                                    <tr>
                                                        <td>Nivel De Usuario:</td>
                                                        <td runat="server" id="nivelUSer"></td>
                                                    </tr>
                                                    <tr>
                                                        <td>Grupo:</td>
                                                        <td runat="server" cssclass="form-control" id="provinc"></td>
                                                    </tr>
                                                    <tr>
                                                        <td>Nombre Completo:</td>
                                                        <td>
                                                            <asp:TextBox ID="nombrecompleto" CssClass="form-control" runat="server"></asp:TextBox>
                                                        </td>
                                                    </tr>

                                                    <tr>
                                                        <td></td>
                                                        <td>
                                                            <asp:CheckBox ID="CheckBox1" runat="server" Text="Cambiar Contraseña" onclick="EnableControl();" />
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td>Contraseña:</td>
                                                        <td>
                                                            <asp:TextBox ID="Contraseña" runat="server" CssClass="form-control" type="password" name="pass1" min="6" max="10" placeholder="Escriba la contraseña"></asp:TextBox>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td>Repetir Contraseña:</td>
                                                        <td>
                                                            <asp:TextBox ID="RepetirContraseña" CssClass="form-control" runat="server" type="password" name="pass2" min="6" max="10" placeholder="Vuelta a escribir la contraseña"></asp:TextBox>
                                                        </td>
                                                    </tr>

                                                    <%--<tr>
                                                        <td>Peso:</td>
                                                        <td runat="server" cssclass="form-control" id="UnidadEjec"></td>
                                                    </tr>--%>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                </div>
                                <!-- Modal Trigger -->

                                <!-- Modal Structure -->
                                <div class="panel-footer">
                                    <!-- Button trigger modal -->
                                    <!-- Modal -->
                                    <div class="modal fade" id="exampleModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
                                        <div class="modal-dialog" role="document">
                                            <div class="modal-content">
                                                <div class="modal-header">
                                                    <h5 class="modal-title" id="exampleModalLabel">Advertencia </h5>
                                                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                                        <span aria-hidden="true">&times;</span>
                                                    </button>
                                                </div>
                                                <div class="modal-body">

                                                    <ul>

                                                        <li><span>El nombre Completo es el que aparecer&aacute; en sus Registros Declarados.</span></li>

                                                        <li><span>La Contrase&ntilde;a debe tener entre 8 y 30 caracteres (al menos 2 num&eacute;ricos).</span></li>

                                                        <li><span>No debe contener el Login (ni viceversa).</span></li>

                                                        <li><span>No debe contener la contrase&ntilde;a anterior (ni viceversa).</span></li>

                                                        <li><span>Debe diferenciarse del Login en al menos 3 caracteres.</span></li>

                                                        <li><span>Debe diferenciarse de la contrase&ntilde;a anterior en al menos 3 caracteres.</span></li>

                                                        <li><span>No debe coincidir con ninguna de las 4 contrase&ntilde;as anteriores.</span></li>

                                                    </ul>
                                                    <br />
                                                    <br />
                                                </div>
                                                <div class="modal-footer">
                                                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Cerrar</button>
                                                    <asp:Button ID="EditarPerfil" class="btn btn-primary" runat="server" Text="Aceptar" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <p class=" btn-group pull-right">
                                        <button type="button" class="btn btn-primary" data-toggle="modal" data-target="#exampleModal">Cambios Datos</button>
                                        <asp:Button ID="Cancelar" runat="server" CssClass="click-me btn btn-success red" Enabled="False" data-toggle="tooltip" data-original-title="Cancelar" Text="Cancelar" />
                                        <asp:Button ID="cerrarrPerfil" runat="server" CssClass="click-me btn btn-success red" Enabled="False" data-toggle="tooltip" data-original-title="Realizar Cambios" Text="Guardar" />
                                    </p>
                                </div>

                            </div>
                            <%--<div class="click-me"><p>click me</p></div>--%>
                        </div>
                    </div>
                    <div class=" container col">
                        <div class="  ">
                            <div class="text-center">
                                Foto de perfil
                                <div id="externalDropZone" class="dropZoneExternal">
                                    <img class=" img-thumbnail" id="uploadedImage" width="150" height="150" src="https://lh5.googleusercontent.com/-b0-k99FZlyE/AAAAAAAAAAI/AAAAAAAAAAA/eu7opA4byxI/photo.jpg?sz=50" alt="" onload="onImageLoad()">
                                </div>
                            </div>
                            <div class="card-body">
                                <div class="uploadContainer">
                                    <dx:ASPxUploadControl ID="UploadControl" ClientInstanceName="UploadControl" runat="server" UploadMode="Auto" AutoStartUpload="True" Width="100%"
                                        ShowProgressPanel="True" DialogTriggerID="externalDropZone" OnFileUploadComplete="UploadControl_FileUploadComplete">
                                        <AdvancedModeSettings EnableDragAndDrop="True" EnableFileList="False" EnableMultiSelect="False" ExternalDropZoneID="externalDropZone" DropZoneText="" />
                                        <ValidationSettings MaxFileSize="4194304" AllowedFileExtensions=".jpg, .jpeg, .gif, .png" ErrorStyle-CssClass="validationMessage" />
                                        <BrowseButton Text="Seleccione una imagen para subir ..." />
                                        <DropZoneStyle CssClass="uploadControlDropZone" />
                                        <ClientSideEvents
                                            DropZoneEnter="function(s, e) { if(e.dropZone.id == 'externalDropZone') setElementVisible('dropZone', true); }"
                                            DropZoneLeave="function(s, e) { if(e.dropZone.id == 'externalDropZone') setElementVisible('dropZone', false); }"
                                            FileUploadComplete="onUploadControlFileUploadComplete"></ClientSideEvents>
                                    </dx:ASPxUploadControl>
                                </div>
                            </div>
                            <div class="card-footer text-center text-muted">
                                <dx:ASPxLabel runat="server" Text="Puede cargar archivos JPG, GIF o PNG." />
                                <br />
                                <dx:ASPxLabel runat="server" Text="El tamaño máximo del archivo es de 4 MB." />
                                <div class="Note">
                                    <p><b>Note.</b>La función de arrastrar y soltar requiere que el navegador del usuario final admita la tecnología HTML5. Significa que solo funciona en navegadores modernos: IE10 +, Safari 6+, Firefox 4+, Google Chrome y Opera 12+.</p>
                                </div>
                            </div>
                        </div>
                    </div>



                </div>








            </div>
        </div>
    </div>
    <br />


</asp:Content>
