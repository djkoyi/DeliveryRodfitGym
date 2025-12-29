Public Class alert
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Try
            correo.InnerText = Session("valor")

        Catch ex As Exception

        End Try
    End Sub

End Class