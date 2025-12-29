Public Class administracion
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Dim conteonota As String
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
        txtRUID.Text = "RU-" + GenerarCadena(1)
        autogeneraIDNOTA()
        MostrarGRUPOS()
        MostrarNIVEL()
        dia()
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
    Protected Function carga() Handles Newregist.ServerClick
        Response.Redirect("/administracion.aspx", True)
    End Function
    Private Sub limpiar()
        txtRUID.Text = String.Empty
        cbxdia.Value = String.Empty
        CheckInDate.Text = String.Empty
        CheckOutDate.Text = String.Empty
        cbxnivel.Value = String.Empty
        cbxgrupo.Value = String.Empty
        txtentradacalorNota.Text = String.Empty
        txtentradacalor.Text = String.Empty
        link1.Text = String.Empty
        txtcalentamientoNta.Text = String.Empty
        txtcalentamiento.Text = String.Empty
        link2.Text = String.Empty
        txtespecificoNota.Text = String.Empty
        txtespecifico.Text = String.Empty
        link3.Text = String.Empty
        txtprincipalNota.Text = String.Empty
        txtprincipal.Text = String.Empty
        link4.Text = String.Empty
    End Sub

    'CRUP-------------------------------------------------------------------------------------
    Public Sub dia()
        Me.cbxdia.DataSource = ObjConsulta.MostraDatos("sp_Consulta_DIAS").Tables(0)
        Me.cbxdia.TextField = "dia"
        Me.cbxdia.ValueField = "ID"
        cbxdia.DataBind()
    End Sub
    Public Sub MostrarGRUPOS()
        Me.cbxgrupo.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_grupo").Tables(0)
        Me.cbxgrupo.TextField = "grupo"
        Me.cbxgrupo.ValueField = "ID"
        cbxgrupo.DataBind()
    End Sub
    Public Sub MostrarNIVEL()
        Me.cbxnivel.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_nivel").Tables(0)
        Me.cbxnivel.TextField = "nivel"
        Me.cbxnivel.ValueField = "ID"
        cbxnivel.DataBind()
    End Sub
    Private Sub autogeneraIDNOTA()
        Dim ca As String          ' 
        Dim t As Integer
        TblDet = objQuery.MostraDatos("sp_Consulta_NOTA").Tables(0)
        t = TblDet.Rows.Count
        ca = t + 1
        Do While ca.Length < 3
            ca = "00" + ca
        Loop
        conteonota = ca
    End Sub
    Private Sub guardar()
        objQuery.AgregarDatos("SP_GUARDAR_Rutina",
                              txtRUID.Text,
                              cbxdia.Value,
                              CheckInDate.Value,
                              CheckOutDate.Value,
                              cbxnivel.Value,
                              cbxgrupo.Value,
                              txtentradacalorNota.Text, txtentradacalor.Text, link1.Text,
                              txtcalentamientoNta.Text, txtcalentamiento.Text, link2.Text,
                              txtespecificoNota.Text, txtespecifico.Text, link3.Text,
                               txtprincipalNota.Text, txtprincipal.Text, link4.Text)
        objQuery.AgregarDatos("SP_GUARDAR_notas", conteonota, cbxdia.Value, txtdianota.Text, txtRUID.Text)
    End Sub
    Private Sub buscar()
        TblDet = objQuery.MostraDatos("sp_Consulta_RUTINAS", Me.txtidrutina.Text).Tables(0)
        cbxdia.Text = TblDet.Rows(0).Item("dia").ToString
        CheckInDate.Value = TblDet.Rows(0).Item("fecha_inicial").ToString
        CheckOutDate.Value = TblDet.Rows(0).Item("fecha_final").ToString
        cbxnivel.Text = TblDet.Rows(0).Item("nivel").ToString
        cbxgrupo.Text = TblDet.Rows(0).Item("grupo").ToString


        txtentradacalorNota.Text = TblDet.Rows(0).Item("notaentrada").ToString
        txtentradacalor.Text = TblDet.Rows(0).Item("entrada").ToString
        link1.Text = TblDet.Rows(0).Item("URLentrada").ToString

        txtcalentamientoNta.Text = TblDet.Rows(0).Item("notacalentamiento").ToString
        txtcalentamiento.Text = TblDet.Rows(0).Item("calentamiento").ToString
        link2.Text = TblDet.Rows(0).Item("URLcalentamiento").ToString

        txtespecificoNota.Text = TblDet.Rows(0).Item("notaespecifico").ToString
        txtespecifico.Text = TblDet.Rows(0).Item("especifico").ToString
        link3.Text = TblDet.Rows(0).Item("URLespecifico").ToString

        txtprincipalNota.Text = TblDet.Rows(0).Item("notaprincipal").ToString
        txtprincipal.Text = TblDet.Rows(0).Item("principal").ToString
        link4.Text = TblDet.Rows(0).Item("URLprincipal").ToString

    End Sub
    Protected Sub GUARDAR_Click(sender As Object, e As EventArgs)
        'Try

        'If Page.IsPostBack Then
        guardar()
            limpiar()

            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Creado Correctamente! " & "');", True)
        'End If

        'Catch ex As Exception
        '    ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡El usuario ya fue registrado! " & "');", True)
        'End Try
    End Sub
    Protected Sub Editar_Click(sender As Object, e As EventArgs)
        'Try

        'If Page.IsPostBack Then
        guardar()
        limpiar()

        ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Creado Correctamente! " & "');", True)
        'End If

        'Catch ex As Exception
        '    ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡El usuario ya fue registrado! " & "');", True)
        'End Try
    End Sub

    Protected Sub buscar_Click(sender As Object, e As EventArgs)

        Try
            If Page.IsPostBack Then
                limpiar()
                buscar()
            End If
        Catch ex As Exception
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Hubo un error inesperado! " & "');", True)

        End Try

    End Sub
End Class