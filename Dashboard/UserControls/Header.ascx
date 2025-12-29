<%@ Control Language="VB" AutoEventWireup="true" CodeBehind="Header.ascx.vb" Inherits="Dashboard.Header" %>
<div class="demo-header-part demo-area-highlight">

    <dx:BootstrapToolbar runat="server" ClientInstanceName="HeaderToolbar" ID="itemsid" Style="top: 0px; left: 0px">
        <CssClasses Control="demo-header-toolbar p-2 justify-content-end"
            Item="demo-btn-custom-state active-highlight idle-highlight" />
        <SettingsAdaptivity MinRootItemsCount="4"   Enabled="true" />
         <Items>
            <dx:BootstrapToolbarItem IconCssClass="demo-icon demo-icon-menu" CssClass="rounded-circle shadow show-navigation" Name="SideNavToggleBtn" GroupName="SideNavToggleBtn"></dx:BootstrapToolbarItem>
            <dx:BootstrapToolbarItem  Text="Ajustes de usuario"
                CssClass="no-icon demo-header-user-info align-items-center border-0 bg-light text-dark" Name="userr">
                <TextTemplate>
                    <dx:BootstrapImage runat="server" ImageUrl="" ID="foto"></dx:BootstrapImage>

                    <dx:ASPxLabel ID="UserNameLabel"  runat="server" CssClass="user-name"></dx:ASPxLabel>
                </TextTemplate>
                <Items>
                    <dx:BootstrapToolbarMenuItem NavigateUrl="~/perfil.aspx" Name="navigate_profile" Text="Perfil" IconCssClass="demo-icon demo-icon-user" />
                    <dx:BootstrapToolbarMenuItem Name="logout" Text="Salir" IconCssClass="demo-icon demo-icon-logout" />

                </Items>
            </dx:BootstrapToolbarItem>
            <dx:BootstrapToolbarItem AdaptiveText="Color scheme" IconCssClass="demo-icon demo-icon-settings m-0" CssClass="demo-header-toolbar-settings rounded-circle shadow ml-2">
                <Items>
                    <dx:BootstrapToolbarMenuItem GroupName="theme" Name="theme-light" Text="Light Theme" IconCssClass="demo-icon-light-theme" Checked="true"></dx:BootstrapToolbarMenuItem>
                    <dx:BootstrapToolbarMenuItem GroupName="theme" Name="theme-dark" Text="Dark Theme" IconCssClass="demo-icon-dark-theme"></dx:BootstrapToolbarMenuItem>
                </Items>
            </dx:BootstrapToolbarItem>
        </Items>
        <ClientSideEvents ItemClick="function(s, e) {
  if(e.item.name == 'logout')
{
$.ajax({
url: '/logout',
cache: false,
 success: function(msg) 
{
window.location.href = window.location;
}, 
error: function () 
{ 
alert('Logout failed');
}
});
}

}" />
    </dx:BootstrapToolbar>





</div>
