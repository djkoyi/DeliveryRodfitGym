Public Class dia
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Public Property terminoarriba As String
    Public Property terminoabajo As String
    Public Property terminoarriba1 As String
    Public Property terminoabajo1 As String
    Public Property terminoarriba2 As String
    Public Property terminoabajo2 As String
    Public Property terminoarriba3 As String
    Public Property terminoabajo3 As String
    Public Property terminoarriba4 As String
    Public Property terminoabajo4 As String
    Public Property terminoarriba5 As String
    Public Property terminoabajo5 As String

    Public Property hide5 As String
    Public Property hide6 As String
    'entradaPOP1.HeaderText = IIf(TblDet.Rows(0).Item("entrada") Is DBNull.Value, "", Convert.ToString(TblDet.Rows(0).Item("entrada")))

    Private Sub MOSTRAR_User()
        'Try
        TblDet = ObjConsulta.MostraDatos("sp_Consulta_RUTINA_USUARIO-", Session("valor"), Session("DiaSeleccion"), "BQ-01").Tables(0)
        If TblDet.Rows.Count > 0 Then
            cartanota.FindItemOrGroupByName("DiaSemana").Caption = TblDet.Rows(0).Item("dia").ToString
            nota.InnerText = TblDet.Rows(0).Item("nota_dia").ToString
            terminoarriba2 = TblDet.Rows(0).Item("TERMINOUP").ToString
            terminoabajo2 = TblDet.Rows(0).Item("TERMINODOWM").ToString

        End If

        ENTRADA_Repeater.DataSource = TblDet
        ENTRADA_Repeater.DataBind()

        TblDet = ObjConsulta.MostraDatos("sp_Consulta_RUTINA_USUARIO-", Session("valor"), Session("DiaSeleccion"), "BQ-02").Tables(0)
        If TblDet.Rows.Count > 0 Then
            terminoarriba3 = TblDet.Rows(0).Item("TERMINOUP").ToString
            terminoabajo3 = TblDet.Rows(0).Item("TERMINODOWM").ToString

        End If
        CALENTAMIENTO_Repeater.DataSource = TblDet
        CALENTAMIENTO_Repeater.DataBind()

        TblDet = ObjConsulta.MostraDatos("sp_Consulta_RUTINA_USUARIO-", Session("valor"), Session("DiaSeleccion"), "BQ-03").Tables(0)
        If TblDet.Rows.Count > 0 Then
            terminoarriba = TblDet.Rows(0).Item("TERMINOUP").ToString
            terminoabajo = TblDet.Rows(0).Item("TERMINODOWM").ToString

        End If
        ESPECIFICOR_epeater.DataSource = TblDet
        ESPECIFICOR_epeater.DataBind()

        TblDet = ObjConsulta.MostraDatos("sp_Consulta_RUTINA_USUARIO-", Session("valor"), Session("DiaSeleccion"), "BQ-04").Tables(0)
        If TblDet.Rows.Count > 0 Then
            terminoarriba1 = TblDet.Rows(0).Item("TERMINOUP").ToString
            terminoabajo1 = TblDet.Rows(0).Item("TERMINODOWM").ToString

        End If
        PRINCIPAxL_Repeater.DataSource = TblDet
        PRINCIPAxL_Repeater.DataBind()

        TblDet = ObjConsulta.MostraDatos("sp_Consulta_RUTINA_USUARIO-", Session("valor"), Session("DiaSeleccion"), "BQ-05").Tables(0)
        If TblDet.Rows.Count > 0 Then
            terminoarriba4 = TblDet.Rows(0).Item("TERMINOUP").ToString
            terminoabajo4 = TblDet.Rows(0).Item("TERMINODOWM").ToString
        Else
            hide5 = "hide"

        End If
        HIPERTROFIA_Repeater.DataSource = TblDet
        HIPERTROFIA_Repeater.DataBind()

        TblDet = ObjConsulta.MostraDatos("sp_Consulta_RUTINA_USUARIO-", Session("valor"), Session("DiaSeleccion"), "BQ-06").Tables(0)
        If TblDet.Rows.Count > 0 Then
            terminoarriba5 = TblDet.Rows(0).Item("TERMINOUP").ToString
            terminoabajo5 = TblDet.Rows(0).Item("TERMINODOWM").ToString
        Else
            hide6 = "hide"

        End If
        DESAFIO_Repeater.DataSource = TblDet
        DESAFIO_Repeater.DataBind()



    End Sub

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not Me.IsPostBack Then

            MOSTRAR_User()
        End If
        'If ASPxCallbackPanel2.IsCallback Then

        'End If
    End Sub
    Private Sub User_perfil()
        Try
            TblDet = ObjConsulta.MostraDatos("sp_Consulta_usuario_datos", Session("valor")).Tables(0)
            Session("Nivel") = TblDet.Rows(0).Item("nivel").ToString
            Session("Grupo") = TblDet.Rows(0).Item("grupo").ToString

        Catch ex As Exception
        End Try
    End Sub
    'Protected Sub divcontrol()
    '    If entrada1.InnerText = String.Empty Then
    '        DIVentrada.FindItemOrGroupByName("DIVentrada11").Visible = False
    '        DIVentrada.FindItemOrGroupByName("DIVentrada12").Visible = False
    '        DIVentrada.FindItemOrGroupByName("DIVentrada13").Visible = False
    '    Else
    '        DIVentrada.FindItemOrGroupByName("DIVentrada11").Visible = True
    '        DIVentrada.FindItemOrGroupByName("DIVentrada12").Visible = True
    '        DIVentrada.FindItemOrGroupByName("DIVentrada13").Visible = True
    '    End If
    '    If entrada2.InnerText = String.Empty Then
    '        DIVentrada.FindItemOrGroupByName("DIVentrada21").Visible = False
    '        DIVentrada.FindItemOrGroupByName("DIVentrada22").Visible = False
    '        DIVentrada.FindItemOrGroupByName("DIVentrada23").Visible = False
    '    Else
    '        DIVentrada.FindItemOrGroupByName("DIVentrada21").Visible = True
    '        DIVentrada.FindItemOrGroupByName("DIVentrada22").Visible = True
    '        DIVentrada.FindItemOrGroupByName("DIVentrada23").Visible = True
    '    End If
    '    If entrada3.InnerText = String.Empty Then
    '        DIVentrada.FindItemOrGroupByName("DIVentrada31").Visible = False
    '        DIVentrada.FindItemOrGroupByName("DIVentrada32").Visible = False
    '        DIVentrada.FindItemOrGroupByName("DIVentrada33").Visible = False
    '    Else
    '        DIVentrada.FindItemOrGroupByName("DIVentrada31").Visible = True
    '        DIVentrada.FindItemOrGroupByName("DIVentrada32").Visible = True
    '        DIVentrada.FindItemOrGroupByName("DIVentrada33").Visible = True
    '    End If
    '    If entrada4.InnerText = String.Empty Then
    '        DIVentrada.FindItemOrGroupByName("DIVentrada41").Visible = False
    '        DIVentrada.FindItemOrGroupByName("DIVentrada42").Visible = False
    '        DIVentrada.FindItemOrGroupByName("DIVentrada43").Visible = False
    '    Else
    '        DIVentrada.FindItemOrGroupByName("DIVentrada41").Visible = True
    '        DIVentrada.FindItemOrGroupByName("DIVentrada42").Visible = True
    '        DIVentrada.FindItemOrGroupByName("DIVentrada43").Visible = True
    '    End If
    'End Sub
End Class