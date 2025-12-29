Imports DevExpress.Web.Bootstrap
Imports System
Imports System.ComponentModel
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls


Partial Public Class WidgetsContainer
    Inherits System.Web.UI.UserControl

    Public Property CssClass As String
    Public Property TabControlCssClass As String

    <DesignerSerializationVisibility(DesignerSerializationVisibility.Content), PersistenceMode(PersistenceMode.InnerProperty), MergableProperty(False), AutoFormatDisable>
    Public ReadOnly Property Widgets As ControlCollection
        Get
            Return WidgetsPlaceholder.Controls
        End Get
    End Property

    Protected Sub TabControl_Init(ByVal sender As Object, ByVal e As EventArgs)
        Dim tabControl = CType(sender, BootstrapTabControl)
        Dim widgetsList = Widgets.OfType(Of IWidget)().ToList()

        For i As Integer = 0 To widgetsList.Count - 1
            tabControl.Tabs.Add(widgetsList(i).Title, "Item" & (i + 1))
        Next

        If Not String.IsNullOrEmpty(TabControlCssClass) Then tabControl.CssClasses.Control += " " & TabControlCssClass
    End Sub
End Class