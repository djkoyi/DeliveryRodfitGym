Imports System
Imports System.Linq

Public Class copysite
    Inherits System.Web.UI.Page
    Implements System.Web.UI.ICallbackEventHandler
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable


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
    Protected Sub cargarData()
        Try


            TblDet = ObjConsulta.MostraDatos("sp_Consulta_RUTINA_USUARIOTABLA", cboDias.Value, cbogrupoSH.Value, cbonivelSH.Value, cboBloque.Value).Tables(0)

            ViewState("dt") = TblDet
            GridView1.DataSource = TryCast(ViewState("dt"), DataTable)
            GridView1.DataBind()
        Catch ex As Exception

        End Try
    End Sub

    Protected Sub BindGrid()
        GridView1.DataSource = TryCast(ViewState("dt"), DataTable)
        GridView1.DataBind()
    End Sub

    Public Sub MostrarGRUPOS()
        Me.cbxgrupo.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_grupo").Tables(0)
        Me.cbxgrupo.TextField = "grupo"
        Me.cbxgrupo.ValueField = "ID"
        cbxgrupo.DataBind()

        cbogrupoSH.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_grupo").Tables(0)
        cbogrupoSH.TextField = "grupo"
        cbogrupoSH.ValueField = "ID"
        cbogrupoSH.DataBind()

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


        cbonivelSH.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_nivel").Tables(0)
        cbonivelSH.TextField = "nivel"
        cbonivelSH.ValueField = "ID"
        cbonivelSH.DataBind()


    End Sub

    Protected Sub OnRowDeleting(sender As Object, e As GridViewDeleteEventArgs)

        Dim index As Integer = Convert.ToInt32(e.RowIndex)
        Dim dt As DataTable = TryCast(ViewState("dt"), DataTable)
        dt.Rows(index).Delete()
        ViewState("dt") = dt
        BindGrid()
    End Sub
    Protected Sub OnRowDataBound(sender As Object, e As GridViewRowEventArgs)
        If e.Row.RowType = DataControlRowType.DataRow Then
            Dim item As String = e.Row.Cells(0).Text
            For Each button As Button In e.Row.Cells(2).Controls.OfType(Of Button)()
                If button.CommandName = "Delete" Then
                    button.Attributes("onclick") = "if(!confirm('Do you want to delete " + item + "?')){ return false; };"
                End If
            Next
        End If
    End Sub


    Protected Sub GridView2_RowDataBound(sender As Object, e As GridViewRowEventArgs)
        If e.Row.RowType = DataControlRowType.DataRow Then
            Dim item As String = e.Row.Cells(0).Text
            For Each button As Button In e.Row.Cells(2).Controls.OfType(Of Button)()
                If button.CommandName = "Delete" Then
                    button.Attributes("onclick") = "if(!confirm('Do you want to delete " + item + "?')){ return false; };"
                End If
            Next
        End If
    End Sub

    Protected Sub CallbackPanel_Callback(ByVal sender As Object, ByVal e As DevExpress.Web.CallbackEventArgsBase)
        cargarData()
    End Sub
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
    Private Sub copysite_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not Me.IsPostBack Then
            Validacion()
            MostrarGRUPOS()
            MostrarNIVEL()
            MostrarTERMINO()
            txtRUID.Text = "RU-" + GenerarCadena(1)
            textrutina.Text = txtRUID.Text
            dia()
            MostraSemana()
            datos()
        End If
    End Sub
    Private Sub datos()
        Try
            textrutina.Text = Request.QueryString("ID").ToString()
            TblDet = ObjConsulta.MostraDatos("sp_Consulta_RUTINAS_", Request.QueryString("ID").ToString()).Tables(0)
            Bloque.Value = TblDet.Rows(0).Item("BLOQUE").ToString
            txtentradacalorNota.Text = TblDet.Rows(0).Item("NOTAEJER").ToString
            CBOXCLIENTE.Text = TblDet.Rows(0).Item("EJERCICIO").ToString
            cbxgrupo.Value = TblDet.Rows(0).Item("GRUPO").ToString
            cbxnivel.Value = TblDet.Rows(0).Item("NIVEL").ToString
            cboxTERarriba.Text = TblDet.Rows(0).Item("TERMINOUP").ToString
            cboxTERabajo.Text = TblDet.Rows(0).Item("TERMINODOWM").ToString
            txtrepeticion.Value = TblDet.Rows(0).Item("REPETICION").ToString

            'cargatabla
            Dim valor As String

            If Request.QueryString("Dia").ToString() = "Lunes" Then
                valor = "1"
            ElseIf Request.QueryString("Dia").ToString() = "Martes" Then
                valor = "2"
            ElseIf Request.QueryString("Dia").ToString() = "Miercoles" Then
                valor = "3"
            ElseIf Request.QueryString("Dia").ToString() = "Jueves" Then
                valor = "4"
            ElseIf Request.QueryString("Dia").ToString() = "Viernes" Then
                valor = "5"
            ElseIf Request.QueryString("Dia").ToString() = "Sabado" Then
                valor = "6"
            End If
            Dim valorBq As String
            If Request.QueryString("Bloque").ToString() = "ENTRADA EN CALOR" Then
                valorBq = "BQ-01"
            ElseIf Request.QueryString("Bloque").ToString() = "CALENTAMIENTO GENERAL" Then
                valorBq = "BQ-02"
            ElseIf Request.QueryString("Bloque").ToString() = "BLOQUE ESPECIFICO" Then
                valorBq = "BQ-03"
            ElseIf Request.QueryString("Bloque").ToString() = "BLOQUE PRINCIPAL" Then
                valorBq = "BQ-04"
            End If
            cboDias.Text = Request.QueryString("Dia").ToString()
            cboBloque.Text = Request.QueryString("Bloque").ToString()
            cbogrupoSH.Text = Request.QueryString("Grupo").ToString()
            cbonivelSH.Text = Request.QueryString("Nivel").ToString()
            TblDet = ObjConsulta.MostraDatos("sp_Consulta_RUTINA_USUARIOTABLA", valor, cbogrupoSH.Value, cbonivelSH.Value, valorBq).Tables(0)
            ViewState("dt") = TblDet
            GridView1.DataSource = TryCast(ViewState("dt"), DataTable)
            GridView1.DataBind()
            Try
                TblDet = ObjConsulta.MostraDatos("sp_Consulta_ASIGNACION", Request.QueryString("ID").ToString()).Tables(0)
                cbxdia.Value = TblDet.Rows(0).Item("DIA").ToString
                CboxSemana.Value = TblDet.Rows(0).Item("SEMANA").ToString
                textrutina.Value = TblDet.Rows(0).Item("IDRUTINA").ToString
            Catch ex As Exception

            End Try

        Catch ex As Exception

        End Try
    End Sub

    Public Sub dia()
        Me.cbxdia.DataSource = ObjConsulta.MostraDatos("sp_Consulta_DIAS").Tables(0)
        Me.cbxdia.TextField = "dia"
        Me.cbxdia.ValueField = "ID"
        cbxdia.DataBind()


    End Sub
    Public Sub MostraSemana()
        Me.CboxSemana.DataSource = ObjConsulta.MostraDatos("sp_Consulta_semana").Tables(0)
        Me.CboxSemana.TextField = "semana"
        Me.CboxSemana.ValueField = "id"
        CboxSemana.DataBind()

    End Sub

    Public Sub RaiseCallbackEvent(eventArgument As String) Implements ICallbackEventHandler.RaiseCallbackEvent
        Throw New NotImplementedException()
    End Sub

    Public Function GetCallbackResult() As String Implements ICallbackEventHandler.GetCallbackResult
        Throw New NotImplementedException()
    End Function
    Protected Sub Unnamed_Click(sender As Object, e As EventArgs)
        cargarData()
    End Sub



    Protected Sub BtnSave_Click(sender As Object, e As EventArgs)
        objQuery.AgregarDatos("SP_GUARDAR_ASIGNACION", cbxdia.Text, CboxSemana.Text, textrutina.Text, Date.Now)
        objQuery.AgregarDatos("SP_GUARDAR_Rutinas", txtRUID.Text, Bloque.Value, txtentradacalorNota.Text, CBOXCLIENTE.Value, cbxgrupo.Value, cbxnivel.Value, txtrepeticion.Text, cboxTERarriba.Text, cboxTERabajo.Text)

        ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Datos guardados! " & "');", True)

    End Sub

    Protected Sub btnedit_Click(sender As Object, e As EventArgs)
        objQuery.AgregarDatos("SP_UPDATE_usuario_Asignacion_Rutinas", cbxdia.Text, CboxSemana.Text, textrutina.Text, Date.Now)
        objQuery.AgregarDatos("SP_UPDATE_Rutinas", textrutina.Text, Bloque.Value, txtentradacalorNota.Text, CBOXCLIENTE.Value, cbxgrupo.Value, cbxnivel.Value, txtrepeticion.Text, cboxTERarriba.Text, cboxTERabajo.Text)

        ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Datos Editados! " & "');", True)

    End Sub

    Protected Sub btndelete_Click(sender As Object, e As EventArgs)
        objQuery.AgregarDatos("SP_ELIMINAR_Rutinas_Y_ASIGNACION", Request.QueryString("ID").ToString())
        ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Datos Eliminados! " & "');", True)

    End Sub
End Class