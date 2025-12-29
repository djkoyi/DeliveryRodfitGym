
Public Class clonador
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

    Protected Sub cargarDataCLON()
        'Try


        TblDet = ObjConsulta.MostraDatos("sp_Consulta_RUTINA_USUARIOCLONADO", CBODIASEM2.Value, CBOGRUPO2.Value, CBONIBEL2.Value).Tables(0)

        ViewState("dtCLON") = TblDet
        GridView2.DataSource = TryCast(ViewState("dtCLON"), DataTable)
        GridView2.DataBind()
        'Catch ex As Exception

        'End Try
    End Sub
    Protected Sub BindGrid2()
        GridView2.DataSource = TryCast(ViewState("dtCLON"), DataTable)
        GridView2.DataBind()
    End Sub

    Public Sub MostrarGRUPOS()
        CBOGRUPO2.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_grupo").Tables(0)
        CBOGRUPO2.TextField = "grupo"
        CBOGRUPO2.ValueField = "ID"
        CBOGRUPO2.DataBind()
        cbogrupoclon.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_grupo").Tables(0)
        cbogrupoclon.TextField = "grupo"
        cbogrupoclon.ValueField = "ID"
        cbogrupoclon.DataBind()
    End Sub

    Public Sub MostrarNIVEL()
        CBONIBEL2.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_nivel").Tables(0)
        CBONIBEL2.TextField = "nivel"
        CBONIBEL2.ValueField = "ID"
        CBONIBEL2.DataBind()

        cbonivelclon.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_nivel").Tables(0)
        cbonivelclon.TextField = "nivel"
        cbonivelclon.ValueField = "ID"
        cbonivelclon.DataBind()
    End Sub

    Protected Sub GridView2_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)
        Dim index As Integer = Convert.ToInt32(e.RowIndex)
        Dim dt As DataTable = TryCast(ViewState("dtCLON"), DataTable)
        dt.Rows(index).Delete()
        ViewState("dtCLON") = dt
        BindGrid2()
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

            MostraSemana()
            datos()
        End If
    End Sub
    Private Sub datos()
        Try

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


        Catch ex As Exception

        End Try
    End Sub


    Public Sub MostraSemana()

        Me.cbosemanax3.DataSource = ObjConsulta.MostraDatos("sp_Consulta_semana").Tables(0)
        Me.cbosemanax3.TextField = "semana"
        Me.cbosemanax3.ValueField = "id"
        cbosemanax3.DataBind()
    End Sub

    Public Sub RaiseCallbackEvent(eventArgument As String) Implements ICallbackEventHandler.RaiseCallbackEvent
        Throw New NotImplementedException()
    End Sub

    Public Function GetCallbackResult() As String Implements ICallbackEventHandler.GetCallbackResult
        Throw New NotImplementedException()
    End Function

    Protected Sub BTNCLON_Click(sender As Object, e As EventArgs)
        cargarDataCLON()
    End Sub

    Protected Sub BTNCLONARTAB_Click(sender As Object, e As EventArgs)
        For Each row As GridViewRow In GridView2.Rows
            Dim IDRUTINACODE As String
            IDRUTINACODE = "RU-" + GenerarCadena(1)
            Dim varbloque As String
            If row.Cells(3).Text = "&nbsp;" Then
                varbloque = String.Empty
            Else
                varbloque = row.Cells(3).Text
            End If
            Dim varnotaejer As String
            If row.Cells(7).Text = "&nbsp;" Then
                varnotaejer = String.Empty
            Else
                varnotaejer = row.Cells(7).Text
            End If
            Dim varcodejercicio As String
            If row.Cells(8).Text = "&nbsp;" Then
                varcodejercicio = String.Empty
            Else
                varcodejercicio = row.Cells(8).Text
            End If
            Dim vargrupo As String
            If row.Cells(5).Text = "&nbsp;" Then
                vargrupo = String.Empty
            Else
                vargrupo = row.Cells(5).Text
            End If
            Dim varnivel As String
            If row.Cells(6).Text = "&nbsp;" Then
                varnivel = String.Empty
            Else
                varnivel = row.Cells(6).Text
            End If
            Dim varrepeticion As String
            If row.Cells(11).Text = "&nbsp;" Then
                varrepeticion = String.Empty
            Else
                varrepeticion = row.Cells(11).Text
            End If
            Dim varTERarriba As String
            If row.Cells(12).Text = "&nbsp;" Then
                varTERarriba = String.Empty
            Else
                varTERarriba = row.Cells(12).Text
            End If
            Dim varTERarribajo As String
            If row.Cells(13).Text = "&nbsp;" Then
                varTERarribajo = String.Empty
            Else
                varTERarribajo = row.Cells(13).Text
            End If
            Dim vardia As String
            If row.Cells(1).Text = "&nbsp;" Then
                vardia = String.Empty
            Else
                vardia = row.Cells(1).Text
            End If
            Dim varSEMANA As String
            If row.Cells(2).Text = "&nbsp;" Then
                varSEMANA = String.Empty
            Else
                varSEMANA = row.Cells(2).Text
            End If
            Dim tiempo As DateTime
            tiempo = DateTime.Now
            'objQuery.AgregarDatos("SP_GUARDAR_Rutinas", IDRUTINACODE, varbloque, varnotaejer, varcodejercicio, cbogrupoclon.Value, cbonivelclon.Value, varrepeticion, varTERarriba, varTERarribajo)
            'objQuery.AgregarDatos("SP_GUARDAR_ASIGNACION", cbodiaclon.Text, cbosemanax3.Text, IDRUTINACODE, tiempo)
            'System.Threading.Thread.Sleep(10)
            'ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Datos Clonados! " & "');", True)
        Next
    End Sub



End Class