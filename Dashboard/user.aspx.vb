Imports System.Drawing
Imports System.Net.Mail
Public Class user
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Private Sub Validacion()
        Try
            Dim Rango As String
            Tbl = ObjConsulta.MostraDatos("sp_Consulta_usuario_datos", Session("valor")).Tables(0)
            Rango = Tbl.Rows(0).Item("privilegios").ToString
            If Rango = "Administrador" Then
            Else
                'DevExpress.Web.ASPxWebControl.RedirectOnCallback("/error.aspx")
                Response.Redirect("/error.aspx", True)
            End If
        Catch ex As Exception
        End Try
    End Sub
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Page.IsPostBack = False Then
            Validacion()
            txtpass.Text = GenerarCadena(8)
            MostrarGRUPOS()
            MostrarNIVEL()
            MostraSemana()
            MostrarPRIVILEGIO()
            IDfirma.Text = "Entrenador " + Session("firma")
        End If
    End Sub

    Private Function GenerarCadena(ByVal numeroCaracteres As Integer) As String
        ' Dimensionamos un array para almacenar tanto las
        ' letras mayúsculas como minúsculas (52 letras).
        '
        Dim letras(51) As String
        ' Rellenamos el array.
        '
        Dim n As Integer
        For item As Int32 = 65 To 90
            letras(n) = Chr(item)
            letras(n + 1) = letras(n).ToLower
            n += 2
        Next
        Dim cadenaAleatoria As String = String.Empty
        ' Iniciamos el generador de números aleatorios
        '
        Dim rnd As New Random(DateTime.Now.Millisecond)
        For n = 0 To numeroCaracteres
            Dim numero As Integer = rnd.Next(0, 51)
            cadenaAleatoria &= letras(numero)
        Next
        Return cadenaAleatoria
    End Function

    Public Sub MostrarGRUPOS()
        Me.cbxgrupo.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_grupo").Tables(0)
        Me.cbxgrupo.TextField = "grupo"
        Me.cbxgrupo.ValueField = "ID"
        cbxgrupo.DataBind()
    End Sub
    Public Sub MostrarNIVEL()
        Me.cbxnivel.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_nivel").Tables(0)
        Me.cbxnivel.TextField = "nivel"
        Me.cbxnivel.ValueField = "ID"
        cbxnivel.DataBind()
    End Sub
    Public Sub MostraSemana()
        Me.CboxSemana.DataSource = ObjConsulta.MostraDatos("sp_Consulta_semana").Tables(0)
        Me.CboxSemana.TextField = "semana"
        Me.CboxSemana.ValueField = "id"
        CboxSemana.DataBind()
    End Sub
    Public Sub MostrarPRIVILEGIO()
        Me.Cboxprivilegio.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_PRIVILEGIO").Tables(0)
        Me.Cboxprivilegio.TextField = "privilegio"
        Me.Cboxprivilegio.ValueField = "privilegio"
        Cboxprivilegio.DataBind()
    End Sub
    Private Sub guardar()
        Dim fotop As String = "~/Dashboard/User.png"
        objQuery.AgregarDatos("SP_GUARDAR_Usuario", txtCorreo.Text,
                                  Funciones.SHA1(txtpass.Text),
                                    txtNombre.Text,
                              txtcumple.Text, DBNull.Value, CboxSemana.Value,
                                    Cboxprivilegio.Text,
                                    txtcel.Text,
                              fotop, cbxgrupo.Value, cbxnivel.Value,
                              IDfirma.Text)
        objQuery.AgregarDatos("SP_GUARDAR_VALIDACION_USUARIOS", txtCorreo.Text, True)
    End Sub
    Private Sub editar()
        objQuery.AgregarDatos("SP_UPDATE_usuario", txtCorreo.Text,
                                                   txtNombre.Text,
                                                   txtcumple.Text,
                                                   CboxSemana.Text,
                                                   Cboxprivilegio.Text,
                                                   txtcel.Text,
                                                   cbxgrupo.Value,
                                                   cbxnivel.Value,
                                                   IDfirma.Text)

    End Sub
    Protected Sub BootstrapGridView1_HtmlDataCellPrepared(sender As Object, e As DevExpress.Web.Bootstrap.BootstrapGridViewTableDataCellEventArgs)
        If e.DataColumn.FieldName <> "dia" Then
            Return
        End If
        If Convert.ToString(e.CellValue) = "Sin asignar" Then
            e.Cell.BackColor = Color.Salmon
            e.Cell.Font.Bold = True
            e.Cell.ForeColor = Color.Blue
        Else
            e.Cell.BackColor = Color.LightBlue
        End If

    End Sub
    Private Sub buscar()
        TblDet = objQuery.MostraDatos("sp_Consulta_usuario_datos", Me.txtbuscarcorreo.Value).Tables(0)
        CboxSemana.Text = TblDet.Rows(0).Item("semana").ToString
        Cboxprivilegio.Text = TblDet.Rows(0).Item("privilegios").ToString
        txtNombre.Text = TblDet.Rows(0).Item("personal").ToString
        txtCorreo.Text = TblDet.Rows(0).Item("correo").ToString
        txtcumple.Value = TblDet.Rows(0).Item("cumple").ToString
        txtcel.Text = TblDet.Rows(0).Item("celular").ToString
        cbxgrupo.Text = TblDet.Rows(0).Item("grupo").ToString
        cbxnivel.Text = TblDet.Rows(0).Item("nivel").ToString
        BtnSave.Enabled = False
    End Sub
    Private Sub PassNueva()
        objQuery.AgregarDatos("SP_UPDATE_usuario_soloPass", Me.txtbuscarcorreo.Value, Funciones.SHA1(txtpass.Text))
    End Sub
    Private Sub limpiar()

        txtNombre.Text = String.Empty
        txtCorreo.Text = String.Empty
        txtcumple.Text = String.Empty
        txtcel.Text = String.Empty
        Cboxprivilegio.Text = String.Empty
        CboxSemana.Text = String.Empty

    End Sub

    Protected Sub buscar_Click(sender As Object, e As EventArgs)
        If Page.IsPostBack Then

            Try
                limpiar()
                buscar()
            Catch ex As Exception
                ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Hubo un error inesperado! " & "');", True)

            End Try
        End If
    End Sub
    Protected Sub guardar_Click(sender As Object, e As EventArgs)
        'Try

        If Page.IsPostBack Then
            guardar()
            correo()
            limpiar()
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Creado Correctamente! " & "');", True)
        End If

        'Catch ex As Exception
        '    ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡El usuario ya fue registrado! " & "');", True)
        'End ~Try~
    End Sub
    Protected Sub editar_Click(sender As Object, e As EventArgs)
        Try

            If Page.IsPostBack Then
                editar()
                limpiar()
                BtnSave.Enabled = True
                ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Editado Correctamente! " & "');", True)

            End If

        Catch ex As Exception
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Usuario no encontrado.! " & "');", True)
        End Try
    End Sub
    Protected Sub restpass_Click(sender As Object, e As EventArgs)
        Try

            If Page.IsPostBack Then
                PassNueva()
                correo()
                limpiar()

                ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Editado Correctamente! " & "');", True)
            End If

        Catch ex As Exception
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Usuario no encontrado.! " & "');", True)
        End Try
    End Sub
    Private Sub desactivar()
        objQuery.AgregarDatos("SP_UPDATE_VALIDACION_USUARIOS", Me.txtbuscarcorreo.Value, False)
    End Sub
    Private Sub activar()
        objQuery.AgregarDatos("SP_UPDATE_VALIDACION_USUARIOS", Me.txtbuscarcorreo.Value, True)
    End Sub
    Protected Sub desactivar_Click(sender As Object, e As EventArgs)
        Try

            If Page.IsPostBack Then
                desactivar()
                limpiar()

                ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Desactivado Correctamente! " & "');", True)
            End If

        Catch ex As Exception
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Usuario no encontrado.! " & "');", True)
        End Try
    End Sub
    Protected Sub activar_Click(sender As Object, e As EventArgs)
        Try

            If Page.IsPostBack Then
                activar()
                limpiar()

                ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Activado Correctamente! " & "');", True)
            End If

        Catch ex As Exception
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Usuario no encontrado.! " & "');", True)
        End Try
    End Sub
    Protected Sub ArrivalDateEdit_Validation(ByVal sender As Object, ByVal e As DevExpress.Web.ValidationEventArgs)
        If Not (TypeOf e.Value Is Date) Then
            Return
        End If
        Dim selectedDate As Date = CDate(e.Value)
        Dim currentDate As Date = Date.Now
        If selectedDate.Year <> currentDate.Year OrElse selectedDate.Month <> currentDate.Month Then
            e.IsValid = False
        End If
    End Sub

    Private Sub correo()

        Dim strFrom = New MailAddress("alertas@rodfitgym.com")
        Dim strTo = New MailAddress(txtCorreo.Text)
        Dim MailMsg As New MailMessage(strFrom, strTo)
        MailMsg.BodyEncoding = System.Text.Encoding.GetEncoding("utf-8")
        MailMsg.SubjectEncoding = System.Text.Encoding.Default
        MailMsg.IsBodyHtml = True
        MailMsg.Subject = "Acceso ROTFIT - DELIVERY APP!"
        MailMsg.Body = "<pre>Hola " + txtNombre.Text + "," + vbCrLf + vbCrLf +
        "Queremos darte la bienvenida a RodFitGym a continuaci&oacute;n tus datos de acceso.</pre>

<pre>Correo Electr&oacute;nico:" + txtCorreo.Text + vbCrLf + vbCrLf +
        "Contrase&ntilde;a:" + txtpass.Text + vbCrLf + vbCrLf + "haz clic en el siguiente enlace para iniciar Sesión:

<a href=" + "http://delivery.rodfitgym.com" + " target=" + "_blank" + ">http://delivery.rodfitgym.com</a>

Queremos hacer de su conocimiento, que en su perfil puede cambiar su contrase&ntilde;a.

Si no quieres hacerlo, puedes ignorar y borrar este correo. 

Saludos, 
El equipo de RodFitGym
<a href=" + "http://rodfitgym.com" + " target=" + "_blank" + ">http://rodfitgym.com</a></pre>"
        'MailMsg.Priority = MailPriority.High

        MailMsg.IsBodyHtml = True
        Dim SmtpMail As New SmtpClient
        Dim basicAuthenticationInfo
        SmtpMail.Host = "mail.rodfitgym.com"
        Dim StrA As String = "gmail.com"
        Dim StrB As String = LCase("alertas@rodfitgym.com")
        Dim Stu As Boolean = InStr(StrB, StrA)

        If Stu = True Then
            Try

                SmtpMail.Port = 587
                SmtpMail.DeliveryMethod = SmtpDeliveryMethod.Network
                SmtpMail.UseDefaultCredentials = False
                SmtpMail.Credentials = New System.Net.NetworkCredential("alertas@rodfitgym.com", "$tito1995")
                SmtpMail.EnableSsl = True
                SmtpMail.Send(MailMsg)
                'lblStatus.Text = "sent successfully"

            Catch ex As Exception

                Response.Write(ex.Message)
                Response.Write("<BR><BR>* Please double check the From Address and Password to confirm that both of them are correct. <br>")
                Response.Write("<BR><BR>If you are using gmail smtp to send email for the first time, please refer to this KB to setup your gmail account: http://www.smarterasp.net/support/kb/a1546/send-email-from-gmail-with-smtp-authentication-but-got-5_5_1-authentication-required-error.aspx?KBSearchID=137388")
                Response.End()

            Finally
            End Try

        Else

            Try
                SmtpMail.Port = 25
                SmtpMail.DeliveryMethod = SmtpDeliveryMethod.Network
                SmtpMail.UseDefaultCredentials = False
                SmtpMail.Credentials = New System.Net.NetworkCredential("alertas@rodfitgym.com", "$tito1995")
                SmtpMail.EnableSsl = False
                SmtpMail.Send(MailMsg)
                'lblStatus.Text = "sent successfully"
            Catch ex As Exception
                Response.Write(ex.Message)
                Response.Write("<BR><BR>* Please double check the user From Address and Password to confirm that both of them are correct. <br>")
                Response.End()

            Finally
            End Try
        End If
    End Sub

End Class