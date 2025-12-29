Imports DevExpress.Web
Imports System.Net.Mail
Imports System.Drawing
Public Class asignacion
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Dim info As DataSet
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
        Validacion()
        MostraSemana()
        IDfirma.Text = "Entrenador " + Session("firma")
    End Sub
    Public Sub MostraSemana()
        Me.CboxSemana.DataSource = ObjConsulta.MostraDatos("sp_Consulta_semana").Tables(0)
        Me.CboxSemana.TextField = "semana"
        Me.CboxSemana.ValueField = "id"
        CboxSemana.DataBind()
    End Sub

    Private Function GetItemTooltip(ByVal item As ListEditItem) As String
        Return String.Format("estado: {0}" & Constants.vbCrLf & "Nombre: {1} " & Constants.vbCrLf & "Correo: {2} ", item.GetFieldValue("estado"), item.GetFieldValue("Nombre"), item.GetFieldValue("Correo"))
    End Function
    Protected Sub customersComboBox_ItemTextCellPrepared(ByVal sender As Object, ByVal e As ListBoxItemTextCellPreparedEventArgs)
        If e.Column.FieldName = "Estado" Then
            Dim contactTitle As String = e.Item.GetFieldValue("Estado").ToString()
            If contactTitle = "Sin asignar" Then
                e.TextCell.CssClass &= " owner"
            Else
                e.TextCell.CssClass &= " asignados"
            End If
        End If
    End Sub
    Protected Sub customersComboBox_ItemRowPrepared(ByVal sender As Object, ByVal e As ListBoxItemRowPreparedEventArgs)
        e.Row.ToolTip = GetItemTooltip(e.Item)
    End Sub

    'Protected Sub customersComboBox_SelectedIndexChanged(sender As Object, e As EventArgs) Handles customersComboBox.SelectedIndexChanged
    '    IDfirma.Text = customersComboBox.Value
    'End Sub
    Private Sub restablcer_rutina()
        objQuery.AgregarDatos("SP_UPDATE_usuario_ASGINACION_RUTINA", DBNull.Value, DBNull.Value)

        ', DBNull.Value, DBNull.Value, DBNull.Value, DBNull.Value
    End Sub
    Private Sub guardar()
        objQuery.AgregarDatos("SP_UPDATE_usuario_ASGINACION_RUTINA_ID-e", CBOXCLIENTE.Value, "asignados", CboxSemana.Text)
        CBOXCLIENTE.DataBind()
        BootstrapGridView1.DataBind()
    End Sub
    Protected Sub Unnamed2_Click(sender As Object, e As EventArgs)
        Try
            If Page.IsPostBack Then
                guardar()
                correo()
                limpiar()
                ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Creado Correctamente! " & "');", True)
                'Response.Redirect("/control.aspx", True)
            End If
        Catch ex As Exception
            CBOXCLIENTE.DataBind()
            'ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡El usuario ya fue registrado! " & "');", True)
        End Try
    End Sub
    Private Sub limpiar()
        CBOXCLIENTE.Value = String.Empty
        CboxSemana.Text = String.Empty
        IDfirma.Text = String.Empty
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
    Private Sub correo()
        Dim strFrom = New MailAddress("alertas@rodfitgym.com")
        Dim strTo = New MailAddress(CBOXCLIENTE.Value)
        Dim MailMsg As New MailMessage(strFrom, strTo)
        MailMsg.BodyEncoding = System.Text.Encoding.GetEncoding("utf-8")
        MailMsg.SubjectEncoding = System.Text.Encoding.Default
        MailMsg.IsBodyHtml = True
        MailMsg.Subject = "Acceso ROTFIT - DELIVERY APP!"
        MailMsg.Body = "<pre>Hola " + CBOXCLIENTE.Text + "," + vbCrLf + vbCrLf +
        "Queremos notificarte que se te ha asigando una nueva rutina.</pre>" + vbCrLf + vbCrLf + "

<pre>Para acceder ingresa a: <a href=" + "http://delivery.rodfitgym.com" + " target=" + "_blank" + ">http://delivery.rodfitgym.com</a>

<pre>Si no quieres hacerlo, puedes ignorar y borrar este correo. 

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
    Protected Sub Unnamed_Click(sender As Object, e As EventArgs)
        restablcer_rutina()
        CBOXCLIENTE.DataBind()
        'ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡se ha restablecido  Correctamente! " & "');", True)
    End Sub
End Class