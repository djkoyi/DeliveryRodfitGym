Imports System
Imports System.ComponentModel
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls

Partial Public Class Widget
    Inherits System.Web.UI.UserControl
    Implements IWidget

    Public Property CssClass As String
    Public Property ContentCssClass As String
    Public Property Title As String Implements IWidget.Title

    <DesignerSerializationVisibility(DesignerSerializationVisibility.Content), PersistenceMode(PersistenceMode.InnerProperty), MergableProperty(False), AutoFormatDisable>
    Public ReadOnly Property WidgetContent As ControlCollection
        Get
            Return WidgetContentControl.Controls
        End Get
    End Property

    Protected ReadOnly Property Index As Integer
        Get
            Return Parent.Controls.OfType(Of Widget)().ToList().IndexOf(Me)
        End Get
    End Property
End Class