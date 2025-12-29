Public Class bdejercicios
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
        txtRUID.Text = "EX-" + GenerarCadena(1)
        If Page.IsPostBack Then
            Message.Text = "PostBack"
        Else
            Message.Text = "Non-PostBack"
        End If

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

    Protected Sub Guardar_Click(sender As Object, e As EventArgs)
        Try
            objQuery.AgregarDatos("SP_GUARDAR_Ejercicios_YT", txtRUID.Text, txtentradacalor.Text, link1.Text)

            logo = "fa fa-info-circle"
            mensajePoP = "Se registro correctamente el ejercicio " + txtentradacalor.Text + "!"
            PoPMensaje.ShowOnPageLoad = True

        Catch ex As Exception
            logo = "fa fa-window-close"
            mensajePoP = "Se encontró un error en el proceso!"
            PoPMensaje.ShowOnPageLoad = True
        End Try
    End Sub
End Class