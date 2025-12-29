<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.master" CodeBehind="movimiento.aspx.vb" Inherits="Dashboard.movimiento" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content runat="server" ContentPlaceHolderID="mainContent">
        <link rel="stylesheet" type="text/css" href='<%# ResolveUrl("~/Content/GridView.css") %>' />

    <div class="container-fluid">
        <div class="row">
            <p class="col-12 demo-content-title"> Diccionario</p>
           
        </div>
        <div class="row">
            <div class="col-12">
                <dx:BootstrapGridView ID="BootstrapGridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource">
                    <Settings ShowFilterRow="True" />
                    <SettingsPager AlwaysShowPager="True" EnableAdaptivity="True">
                        <PageSizeItemSettings Visible="True" />
                    </SettingsPager>
                    <SettingsPopup>
                        <HeaderFilter MinHeight="140px"></HeaderFilter>
                    </SettingsPopup>
                    <Columns>
                        <dx:BootstrapGridViewTextColumn FieldName="TERMINO" VisibleIndex="0">
                        </dx:BootstrapGridViewTextColumn>
                        <dx:BootstrapGridViewTextColumn FieldName="DEFINICION" VisibleIndex="1">
                        </dx:BootstrapGridViewTextColumn>
                    </Columns>
                    <SettingsSearchPanel Visible="True" />
                </dx:BootstrapGridView>

    
                <asp:SqlDataSource ID="SqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:rodfitgymConnectionString %>" SelectCommand="sp_Consulta_MOVIMIENTO" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

    
            </div>
        </div>
    </div>
</asp:Content>
