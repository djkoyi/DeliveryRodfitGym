Imports System
Imports System.Linq

Partial Public Class Navigation
    Inherits System.Web.UI.UserControl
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

                'DevExpress.Web.ASPxWebControl.RedirectOnCallback("error.aspx")
                menu.Nodes.FindByName("admin").Visible = False
            End If
        Catch ex As Exception

        End Try
    End Sub
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Page.IsPostBack = False Then
            Validacion()
        End If
    End Sub
End Class