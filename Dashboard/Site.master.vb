Imports System
Imports System.Linq

Public Partial Class Site
    Inherits System.Web.UI.MasterPage
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Protected Sub revision()
        Try
            Dim validado As Boolean
            TblDet = objQuery.MostraDatos("sp_Consulta_validacion_usuario", Session("valor")).Tables(0)
            validado = (TblDet.Rows(0).Item("Estado"))
            If validado = True Then

            Else
                FormsAuthentication.SignOut()
                Session.Abandon()
                FormsAuthentication.RedirectToLoginPage()
            End If


        Catch ex As Exception

        End Try

    End Sub
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        revision()
        Response.Cache.SetNoStore()
    End Sub
End Class