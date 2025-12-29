Imports DevExpress.Web.Bootstrap
Imports System


Partial Public Class [Default]
    Inherits System.Web.UI.Page
    Public Property nombre As String

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not Me.IsPostBack Then

            cleintedatos.DataBind()
        End If
        'If ASPxCallbackPanel2.IsCallback Then

        'End If
    End Sub
#Region "codigo Dia"


    Protected Sub diaLunes(ByVal sender As Object, ByVal e As System.EventArgs)
        limpiarSession()
        Session("Lunes") = Lunes.ToolTip
        dia()
        'Response.Redirect("~/dia.aspx")
        Response.Redirect("/dia.aspx", True)
    End Sub
    Protected Sub diaMartes(ByVal sender As Object, ByVal e As System.EventArgs)
        limpiarSession()
        Session("Martes") = Martes.ToolTip
        dia()
        Response.Redirect("~/dia.aspx")
    End Sub
    Protected Sub diaMiercoles(ByVal sender As Object, ByVal e As System.EventArgs)
        limpiarSession()
        Session("Miercoles") = Miercoles.ToolTip
        dia()
        Response.Redirect("~/dia.aspx")
    End Sub
    Protected Sub diaJueves(ByVal sender As Object, ByVal e As System.EventArgs)
        limpiarSession()
        Session("Jueves") = Jueves.ToolTip
        dia()
        Response.Redirect("~/dia.aspx")
    End Sub
    Protected Sub diaViernes(ByVal sender As Object, ByVal e As System.EventArgs)
        limpiarSession()
        Session("Viernes") = Viernes.ToolTip
        dia()
        Response.Redirect("~/dia.aspx")
    End Sub
    Protected Sub diaSabado(ByVal sender As Object, ByVal e As System.EventArgs)
        limpiarSession()
        Session("Sabado") = Sabado.ToolTip
        dia()
        Response.Redirect("~/dia.aspx")
    End Sub

    Private Sub dia()
        If Session("Martes") = String.Empty And Session("Miercoles") = String.Empty And Session("Jueves") = String.Empty And Session("Viernes") = String.Empty And Session("Sabado") = String.Empty Then
            Session("DiaSeleccion") = Session("Lunes")
        ElseIf Session("Lunes") = String.Empty And Session("Miercoles") = String.Empty And Session("Jueves") = String.Empty And Session("Viernes") = String.Empty And Session("Sabado") = String.Empty Then
            Session("DiaSeleccion") = Session("Martes")
        ElseIf Session("Lunes") = String.Empty And Session("Martes") = String.Empty And Session("Jueves") = String.Empty And Session("Viernes") = String.Empty And Session("Sabado") = String.Empty Then
            Session("DiaSeleccion") = Session("Miercoles")
        ElseIf Session("Lunes") = String.Empty And Session("Martes") = String.Empty And Session("Miercoles") = String.Empty And Session("Viernes") = String.Empty And Session("Sabado") = String.Empty Then
            Session("DiaSeleccion") = Session("Jueves")
        ElseIf Session("Lunes") = String.Empty And Session("Martes") = String.Empty And Session("Miercoles") = String.Empty And Session("Jueves") = String.Empty And Session("Sabado") = String.Empty Then
            Session("DiaSeleccion") = Session("Viernes")
        ElseIf Session("Lunes") = String.Empty And Session("Martes") = String.Empty And Session("Miercoles") = String.Empty And Session("Jueves") = String.Empty And Session("Viernes") = String.Empty Then
            Session("DiaSeleccion") = Session("Sabado")
        End If
    End Sub
    Private Sub limpiarSession()
        Session("Lunes") = String.Empty
        Session("Martes") = String.Empty
        Session("Miercoles") = String.Empty
        Session("Jueves") = String.Empty
        Session("Viernes") = String.Empty
        Session("Sabado") = String.Empty
    End Sub

#End Region
End Class