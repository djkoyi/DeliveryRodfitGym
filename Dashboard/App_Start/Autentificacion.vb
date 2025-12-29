Imports System.Data.SqlClient
Public Class Autentificacion
    Private Sub New()
    End Sub
    Public Shared Function Autenticar(ByVal correo As String, ByVal password As String) As Boolean
        'consulta a la base de datos
        Dim sql As String = "SELECT COUNT(*)" & ControlChars.CrLf &
"                               FROM Usuario" & ControlChars.CrLf &
"                              WHERE correo = @correo AND pass = @pass"
        'cadena conexión
        Using conn As New SqlConnection(ConfigurationManager.ConnectionStrings("default").ToString())
            conn.Open() 'abrimos conexion
            Dim cmd As New SqlCommand(sql, conn) 'ejecutamos la instruccion
            cmd.Parameters.AddWithValue("@correo", correo) 'enviamos los parametros
            cmd.Parameters.AddWithValue("@pass", password)
            Dim count As Integer = Convert.ToInt32(cmd.ExecuteScalar()) 'devuelve la fila afectada
            If count = 0 Then
                Return False
            Else
                Return True
            End If
        End Using
    End Function
End Class
