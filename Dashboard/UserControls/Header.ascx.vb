Imports System
Imports System.Linq
Imports Dashboard.Model
Imports DevExpress.Web
Partial Public Class Header
    Inherits System.Web.UI.UserControl
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        If (Not String.IsNullOrEmpty(Page.Header.Title)) Then
            Page.Header.Title &= " - "
        End If
        Page.Header.Title = Page.Header.Title & "DELIVERY APP"
        Page.Header.DataBind()
        UpdateUserInfo()
    End Sub
    Protected Sub UpdateUserInfo()
        Try
            TblDet = ObjConsulta.MostraDatos("sp_Consulta_PERSONAL_USUARIO", Session("valor")).Tables(0)
            Dim nombre As String = TblDet.Rows(0).Item("personal").ToString
            Dim foto As String = TblDet.Rows(0).Item("foto").ToString
            Dim myAccountItem = itemsid.Items.FindByName("userr")
            Dim userName = CType(myAccountItem.FindControl("UserNameLabel"), ASPxLabel)
            Dim accountImage = CType(myAccountItem.FindControl("foto"), ASPxImage)
            userName.Text = nombre
            Session("firma") = nombre
            If String.IsNullOrEmpty(foto) Then
                accountImage.ImageUrl = "~/Content/Icons/demo-user.svg"
            Else
                accountImage.ImageUrl = foto
            End If
        Catch ex As Exception
            FormsAuthentication.SignOut()
            FormsAuthentication.RedirectToLoginPage()
        End Try
    End Sub
    'Private Sub Validacion()
    '    Try
    '        Dim Rango As String
    '        Tbl = ObjConsulta.MostraDatos("sp_Consulta_usuario_datos", Session("valor")).Tables(0)
    '        Rango = Tbl.Rows(0).Item("privilegios").ToString
    '        If Rango = "Administrador" Then
    '            'ControlAcceso.Visible = True
    '            'Otros.Visible = True
    '        Else
    '            'ControlAcceso.Visible = False
    '            'Otros.Visible = False
    '            'Response.Redirect("error.aspx", True)
    '        End If
    '    Catch ex As Exception

    '    End Try
    'End Sub

End Class