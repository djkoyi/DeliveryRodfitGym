Imports System.Drawing
Public Class control
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Dim info As DataSet
    Public Property logo As String
    Public Property mensajePoP As String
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
    Private Sub autogeneraIDNOTA()
        Dim ca As String          ' 
        Dim t As Integer
        TblDet = objQuery.MostraDatos("sp_Consulta_NOTA").Tables(0)
        t = TblDet.Rows.Count
        ca = t + 1
        Do While ca.Length < 3
            ca = "NO-00" + ca
        Loop
        idnotapop.Text = ca
    End Sub
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Page.IsPostBack = False Then


            Validacion()
            dia()
            idrutina()
            autogeneraIDNOTA()
            MostraSemana()
        End If
        'IDfirma.Text = "Entrenador " + Session("firma")
    End Sub
    Public Sub idrutina()
        Me.cboxrutina.DataSource = ObjConsulta.MostraDatos("sp_Consulta_IDRUTINA").Tables(0)
        Me.cboxrutina.TextField = "ID"
        Me.cboxrutina.ValueField = "ID"
        cboxrutina.DataBind()
    End Sub
    Public Sub dia()
        Me.cbxdia.DataSource = ObjConsulta.MostraDatos("sp_Consulta_DIAS").Tables(0)
        Me.cbxdia.TextField = "dia"
        Me.cbxdia.ValueField = "ID"
        cbxdia.DataBind()
        Me.cboxDiaNota.DataSource = ObjConsulta.MostraDatos("sp_Consulta_DIAS").Tables(0)
        Me.cboxDiaNota.TextField = "dia"
        Me.cboxDiaNota.ValueField = "ID"
        cboxDiaNota.DataBind()
        Me.cboxBuscarDia.DataSource = ObjConsulta.MostraDatos("sp_Consulta_DIAS").Tables(0)
        Me.cboxBuscarDia.TextField = "dia"
        Me.cboxBuscarDia.ValueField = "ID"
        cboxBuscarDia.DataBind()

    End Sub
    Public Sub MostraSemana()
        Me.CboxSemana.DataSource = ObjConsulta.MostraDatos("sp_Consulta_semana").Tables(0)
        Me.CboxSemana.TextField = "semana"
        Me.CboxSemana.ValueField = "id"
        CboxSemana.DataBind()
        Me.cboxSemanaNota.DataSource = ObjConsulta.MostraDatos("sp_Consulta_semana").Tables(0)
        Me.cboxSemanaNota.TextField = "semana"
        Me.cboxSemanaNota.ValueField = "id"
        cboxSemanaNota.DataBind()
        Me.cboxBuscarsemana.DataSource = ObjConsulta.MostraDatos("sp_Consulta_semana").Tables(0)
        Me.cboxBuscarsemana.TextField = "semana"
        Me.cboxBuscarsemana.ValueField = "id"
        cboxBuscarsemana.DataBind()
    End Sub

    'Private Function GetItemTooltip(ByVal item As ListEditItem) As String
    '    Return String.Format("estado: {0}" & Constants.vbCrLf & "Nombre: {1} " & Constants.vbCrLf & "Correo: {2} ", item.GetFieldValue("estado"), item.GetFieldValue("Nombre"), item.GetFieldValue("Correo"))
    'End Function
    'Protected Sub customersComboBox_ItemTextCellPrepared(ByVal sender As Object, ByVal e As ListBoxItemTextCellPreparedEventArgs)
    '    If e.Column.FieldName = "Estado" Then
    '        Dim contactTitle As String = e.Item.GetFieldValue("Estado").ToString()
    '        If contactTitle = "Sin asignar" Then
    '            e.TextCell.CssClass &= " owner"
    '        Else
    '            e.TextCell.CssClass &= " asignados"
    '        End If
    '    End If
    'End Sub
    'Protected Sub customersComboBox_ItemRowPrepared(ByVal sender As Object, ByVal e As ListBoxItemRowPreparedEventArgs)
    '    e.Row.ToolTip = GetItemTooltip(e.Item)
    'End Sub
    Private Sub restablcer_rutina()
        'objQuery.AgregarDatos("SP_DELETE_usuario_Restablcer Rutinas")
    End Sub
    Private Sub guardar()
        objQuery.AgregarDatos("SP_GUARDAR_ASIGNACION", cbxdia.Text, CboxSemana.Text, cboxrutina.Text, Date.Now)
        'CBOXCLIENTE.DataBind()
    End Sub
    Protected Sub Unnamed2_Click(sender As Object, e As EventArgs)
        Try
            If Page.IsPostBack Then
                guardar()
                limpiar()
                ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Creado Correctamente! " & "');", True)
                'Response.Redirect("/control.aspx", True)
                BootstrapGridView1.DataBind()
            End If
        Catch ex As Exception
            objQuery.AgregarDatos("SP_UPDATE_usuario_Asignacion_Rutinas", cbxdia.Text, CboxSemana.Text, cboxrutina.Text, Date.Now)
            'CBOXCLIENTE.DataBind()
            'ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡El usuario ya fue registrado! " & "');", True)
        End Try
    End Sub

    Private Sub limpiar()
        'CBOXCLIENTE.Value = String.Empty
        CboxSemana.Text = String.Empty
        'cboxBuscarsemana.Text = String.Empty
        cboxDiaNota.Text = String.Empty
        cboxrutina.Text = String.Empty
        CboxSemana.Text = String.Empty
        cboxSemanaNota.Text = String.Empty
        cbxdia.Text = String.Empty
        txtnota.Text = String.Empty
        'IDfirma.Text = String.Empty
    End Sub
    Protected Sub Unnamed_Click(sender As Object, e As EventArgs)
        restablcer_rutina()
        objQuery.AgregarDatos("SP_UPDATE_usuario_ASGINACION_RUTINA", DBNull.Value)
        'CBOXCLIENTE.DataBind()
        'ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡se ha restablecido  Correctamente! " & "');", True)
        BootstrapGridView1.DataBind()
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
    Dim idnotaaa As String
    Private Sub buscarnota()
        TblDet = ObjConsulta.MostraDatos("sp_consulta_notas_q", (cboxBuscarDia.Text), (cboxBuscarsemana.Text)).Tables(0)

        cboxDiaNota.Text = IIf(TblDet.Rows(0).Item("Dia") Is DBNull.Value, String.Empty, Convert.ToString(TblDet.Rows(0).Item("Dia")))
        cboxSemanaNota.Text = IIf(TblDet.Rows(0).Item("Semana") Is DBNull.Value, String.Empty, Convert.ToString(TblDet.Rows(0).Item("Semana")))
        txtnota.Text = IIf(TblDet.Rows(0).Item("nota") Is DBNull.Value, String.Empty, Convert.ToString(TblDet.Rows(0).Item("nota")))
        idnotapop.Text = TblDet.Rows(0).Item("idnota").ToString
    End Sub
    Protected Sub buscarNota_Click(sender As Object, e As EventArgs)
        'Try
        buscarnota()
        'Catch ex As Exception
        '    limpiar()

        '    ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡No tiene nota Registrada! " & "');", True)
        'End Try
    End Sub

    Private Sub editarNota()
        objQuery.AgregarDatos("SP_UPDATE_Notas",
                              idnotapop.Text,
                              cboxDiaNota.Text,
                              txtnota.Text,
                              cboxSemanaNota.Text
                             )

    End Sub
    Private Sub GuardarNota()
        objQuery.AgregarDatos("SP_GUARDAR_notas",
                              idnotapop.Text,
                              cboxDiaNota.Text,
                              txtnota.Text,
                              cboxSemanaNota.Text
                             )

    End Sub
    Protected Sub GuadarNota_Click(sender As Object, e As EventArgs)
        'Try


        GuardarNota()
        limpiar()
        ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Editado Correctamente! " & "');", True)

        'Catch ex As Exception
        '    limpiar()
        '    ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡ERROR EN LA EDICION! " & "');", True)
        'End Try
    End Sub
    Protected Sub EditarNota_Click(sender As Object, e As EventArgs)
        'Try


        editarNota()
        limpiar()
        ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Editado Correctamente! " & "');", True)

        'Catch ex As Exception
        '    limpiar()
        '    ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡ERROR EN LA EDICION! " & "');", True)
        'End Try
    End Sub
End Class