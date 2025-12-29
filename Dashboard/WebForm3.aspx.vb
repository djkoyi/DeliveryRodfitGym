Imports System.Net.Mail

Public Class WebForm3
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub
    Private Sub btnSend_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btnSend.Click

        Dim strFrom = New MailAddress(txtFrom.Text)
        Dim strTo = New MailAddress(txtTo.Text)
        Dim MailMsg As New MailMessage(strFrom, strTo)
        MailMsg.BodyEncoding = System.Text.Encoding.GetEncoding("utf-8")
        MailMsg.SubjectEncoding = System.Text.Encoding.Default
        MailMsg.IsBodyHtml = True
        MailMsg.Subject = "This is a test"
        'MailMsg.
        MailMsg.Body = "This is a sample message using SMTP authentication"
        'MailMsg.Priority = MailPriority.High

        MailMsg.IsBodyHtml = True
        Dim SmtpMail As New SmtpClient
        Dim basicAuthenticationInfo
        SmtpMail.Host = txtMailServer.Text
        Dim StrA As String = "gmail.com"
        Dim StrB As String = LCase(txtFrom.Text)
        Dim Stu As Boolean = InStr(StrB, StrA)

        If Stu = True Then
            Try

                SmtpMail.Port = 587
                SmtpMail.DeliveryMethod = SmtpDeliveryMethod.Network
                SmtpMail.UseDefaultCredentials = False
                SmtpMail.Credentials = New System.Net.NetworkCredential(txtFrom.Text, txtPass.Text)
                SmtpMail.EnableSsl = True
                SmtpMail.Send(MailMsg)
                lblStatus.Text = "sent successfully"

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
                SmtpMail.Credentials = New System.Net.NetworkCredential(txtFrom.Text, txtPass.Text)
                SmtpMail.EnableSsl = False
                SmtpMail.Send(MailMsg)
                lblStatus.Text = "sent successfully"
            Catch ex As Exception
                Response.Write(ex.Message)
                Response.Write("<BR><BR>* Please double check the user From Address and Password to confirm that both of them are correct. <br>")
                Response.End()

            Finally
            End Try
        End If
    End Sub
End Class