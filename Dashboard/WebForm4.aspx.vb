Public Class WebForm4
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not Me.IsPostBack Then
            Me.BindRepeater()
        End If
        If ASPxCallbackPanel2.IsCallback Then

        End If
        Dim selectedValue1 As String = String.Empty
        If ASPxCallbackPanel2.IsCallback Then
            ' Intentionally pauses server-side processing, 
            ' to demonstrate the Loading Panel functionality.

        End If
    End Sub

    Private Sub BindRepeater()
        TblDet = ObjConsulta.MostraDatos("sp_Consulta_RUTINA_USUARIO-", Session("valor"), Session("DiaSeleccion"), "BQ-01").Tables(0)

        Repeater2.DataSource = TblDet
        Repeater2.DataBind()
    End Sub
End Class