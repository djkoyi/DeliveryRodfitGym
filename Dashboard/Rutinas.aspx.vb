Imports System.Drawing
Imports DevExpress.Web
Public Class Rutinas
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
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Validacion()
        MostrarGRUPOS()
        MostrarNIVEL()
        MostrarTERMINO()
        txtRUID.Text = "RU-" + GenerarCadena(1)
 

    End Sub

    Private Sub limpiar()
        txtidrutina.Text = String.Empty
        txtRUID.Text = String.Empty
        cbxnivel.Value = String.Empty
        cbxgrupo.Value = String.Empty
        CBOXCLIENTE.Text = String.Empty
        txtentradacalorNota.Text = String.Empty
        txtrepeticion.Text = String.Empty
        cboxTERarriba.Text = String.Empty
        cboxTERabajo.Text = String.Empty

    End Sub

    'CRUP-------------------------------------------------------------------------------------
    Private Sub guardar()
        objQuery.AgregarDatos("SP_GUARDAR_Rutinas", txtRUID.Text, Bloque.Value, txtentradacalorNota.Text, CBOXCLIENTE.Value, cbxgrupo.Value, cbxnivel.Value, txtrepeticion.Text, cboxTERarriba.Text, cboxTERabajo.Text)
        'CBOXCLIENTE.DataBind()
    End Sub
    Protected Sub guardar_Click(sender As Object, e As EventArgs)
        'Try
        guardar()
            'logo = "fa fa-check"
        'mensajePoP = "Se Guardo con exito La rutina " + "" + txtRUID.Text
        'PoPMensaje.ShowOnPageLoad = True
        'limpiar()
        'txtRUID.Text = "RU-" + GenerarCadena(1)
        'BootstrapGridView1.DataBind()
        'Catch ex As Exception
        '    logo = "fa fa-window-close"
        '    mensajePoP = "Se encontró un error en el proceso!"
        '    PoPMensaje.ShowOnPageLoad = True
        'End Try
    End Sub
    Public Sub MostrarGRUPOS()
        Me.cbxgrupo.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_grupo").Tables(0)
        Me.cbxgrupo.TextField = "grupo"
        Me.cbxgrupo.ValueField = "ID"
        cbxgrupo.DataBind()
    End Sub
    Public Sub MostrarTERMINO()
        Me.txtentradacalorNota.DataSource = ObjConsulta.MostraDatos("sp_Consulta_termino").Tables(0)
        Me.txtentradacalorNota.TextField = "TERMINO"
        Me.txtentradacalorNota.ValueField = "CODIGO"
        txtentradacalorNota.DataBind()

        Me.cboxTERarriba.DataSource = ObjConsulta.MostraDatos("sp_Consulta_termino").Tables(0)
        Me.cboxTERarriba.TextField = "TERMINO"
        Me.cboxTERarriba.ValueField = "CODIGO"
        cboxTERarriba.DataBind()
        Me.cboxTERabajo.DataSource = ObjConsulta.MostraDatos("sp_Consulta_termino").Tables(0)
        Me.cboxTERabajo.TextField = "TERMINO"
        Me.cboxTERabajo.ValueField = "CODIGO"
        cboxTERabajo.DataBind()

    End Sub
    Public Sub MostrarNIVEL()
        Me.cbxnivel.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_nivel").Tables(0)
        Me.cbxnivel.TextField = "nivel"
        Me.cbxnivel.ValueField = "ID"
        cbxnivel.DataBind()
    End Sub
    Private Sub restablcer_rutina()
        objQuery.AgregarDatos("SP_UPDATE_usuario_ASGINACION_RUTINA", DBNull.Value, DBNull.Value)

        ', DBNull.Value, DBNull.Value, DBNull.Value, DBNull.Value
    End Sub

    Private Function GenerarCadena(ByVal numeroCaracteres As Integer) As String
        ' Dimensionamos un array para almacenar tanto las
        ' letras mayúsculas como minúsculas (52 letras).
        '
        Dim letras(51) As String
        ' Rellenamos el array.
        '
        Dim n As Integer
        For item As Int32 = 65 To 90
            letras(n) = Chr(UCase(item))
            letras(n + 1) = letras(n).ToUpper
            n += 2
        Next
        Dim cadenaAleatoria As String = String.Empty
        ' Iniciamos el generador de números aleatorios
        Dim rnd As New Random(DateTime.Now.Millisecond)
        Dim numAleatorio As New Random(CInt(Date.Now.Ticks And Integer.MaxValue))
        System.Convert.ToString(numAleatorio.Next)
        For n = 0 To numeroCaracteres
            Dim numero As Integer = rnd.Next(0, 51)
            cadenaAleatoria &= letras(numero)
        Next
        Return cadenaAleatoria + System.Convert.ToString(numAleatorio.Next(1000, 9999))
    End Function

    Protected Sub BootstrapGridView1_HtmlDataCellPrepared(sender As Object, e As DevExpress.Web.Bootstrap.BootstrapGridViewTableDataCellEventArgs)
        If e.DataColumn.FieldName <> "nota_dia" And e.DataColumn.FieldName <> "dia" Then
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
    Protected Sub btnOK_Click(ByVal sender As Object, ByVal e As EventArgs)
        ' TODO: your code is here to process the popup window's data at the server
        'txtMain.Text = txtPopup.Text

        PoPMensaje.ShowOnPageLoad = False
    End Sub
    Protected Sub buscar()
        TblDet = ObjConsulta.MostraDatos("sp_Consulta_RUTINAS_", RTrim(txtidrutina.Text)).Tables(0)
        Bloque.Text = TblDet.Rows(0).Item("BLOQUE").ToString
        txtentradacalorNota.Text = TblDet.Rows(0).Item("NOTAEJER").ToString
        CBOXCLIENTE.Value = TblDet.Rows(0).Item("EJERCICIO").ToString
        cbxgrupo.Value = TblDet.Rows(0).Item("GRUPO").ToString
        cbxnivel.Value = TblDet.Rows(0).Item("NIVEL").ToString
        cboxTERarriba.Value = TblDet.Rows(0).Item("TERMINOUP").ToString
        cboxTERabajo.Value = TblDet.Rows(0).Item("TERMINODOWM").ToString
        txtrepeticion.Value = TblDet.Rows(0).Item("REPETICION").ToString
        btnsave.Enabled = False

    End Sub

    Protected Sub buscar_Click(sender As Object, e As EventArgs)
        Try
            buscar()
            logo = "fa fa-info-circle"
            mensajePoP = "Búsqueda Finalizada correctamente!"
            PoPMensaje.ShowOnPageLoad = True
        Catch ex As Exception
            logo = "fa fa-window-close"
            mensajePoP = "Se encontró un error en el proceso!"
            PoPMensaje.ShowOnPageLoad = True
        End Try
    End Sub

    Private Sub editar()
        objQuery.AgregarDatos("SP_UPDATE_Rutinas", txtidrutina.Text, Bloque.Value, txtentradacalorNota.Text, CBOXCLIENTE.Value, cbxgrupo.Value, cbxnivel.Value, txtrepeticion.Text, cboxTERarriba.Text, cboxTERabajo.Text)
        btnsave.Enabled = True
    End Sub
    Protected Sub EDITAR_Click(sender As Object, e As EventArgs)

        Try
            editar()
            logo = "fa fa-check"
            mensajePoP = "Se actualizo con exito La rutina " + "" + txtidrutina.Text
            PoPMensaje.ShowOnPageLoad = True
            limpiar()
        Catch ex As Exception
            logo = "fa fa-window-close"
            mensajePoP = "Se encontró un error en el proceso!"
            PoPMensaje.ShowOnPageLoad = True
        End Try
    End Sub
End Class