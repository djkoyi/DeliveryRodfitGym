<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.master" CodeBehind="video.aspx.vb" Inherits="Dashboard.video" %>

<%@ Register Assembly="DevExpress.Web.ASPxHtmlEditor.v22.2, Version=22.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxHtmlEditor" TagPrefix="dx" %>

<%@ Register Assembly="DevExpress.Web.ASPxSpellChecker.v22.2, Version=22.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxSpellChecker" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="mainContent" runat="server">
    <script src="Content/jquery-3.2.1.min.js"></script>
    <div class="service-video-media">

        <div class="video-list">

            <button type="button" class="btn btn-default btn-lg" runat="server" id="YOU1" onclick="entradaPOP1.Show();">
                <i class="fab fa-searchengin"></i>
            </button>
        </div>
        <div class="video-list">
            <button type="button" class="btn btn-default btn-lg" runat="server" id="YOU2" onclick="entradaPOP1.Show();">
                <i class="fab fa-searchengin"></i>
            </button>
        </div>
    </div>
      <dx:ASPxPopupControl CssClass="  " ID="entradaPOP1" runat="server" Modal="true" HeaderText="entradaPOP1"
          PopupElementID="body" ClientInstanceName="entradaPOP1" CloseAction="CloseButton" PopupAction="None"
          PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" AllowDragging="True" Theme="iOS">
          <ContentCollection>
              <dx:PopupControlContentControl runat="server">

                  <iframe id="main-play" width="560" height="315" src="https://www.youtube.com/embed/uTcj2v85y34" frameborder="0" allow="accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>

              </dx:PopupControlContentControl>
          </ContentCollection>
      </dx:ASPxPopupControl>
    <script>
        jQuery(document).ready(function () {


            jQuery('.video-list button').on('click', function () {

                var videoId = jQuery(this).attr('video-id');
                var videoUrl = 'https://www.youtube.com/embed/' + videoId;
                jQuery('#main-play').attr('src', videoUrl);

            });
        });
    </script>

</asp:Content>
