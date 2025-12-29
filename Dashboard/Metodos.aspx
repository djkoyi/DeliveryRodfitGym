<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.master" CodeBehind="Metodos.aspx.vb" Inherits="Dashboard.Metodos" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .text-center {
            text-align: center;
        }

        .row {
            margin-right: -15px;
            margin-left: -15px;
        }

            .row::after, .row::before {
                display: table;
                content: " ";
            }

        .apps-header-image {
            margin: 70px auto;
        }

        .row h2, h1 {
            color: #111;
            letter-spacing: -1px;
            font-weight: 700;
        }

        .btn-wrapper {
            width: 100%;
            text-align: center;
        }

        p {
            font-size: 18px;
            font-weight: 300;
        }

        p {
            margin: 0 0 10px;
        }

        .btn {
            display: inline-block;
            padding: 6px 12px;
            margin-bottom: 0;
            font-size: 14px;
            font-weight: 400;
            line-height: 1.42857143;
            text-align: center;
            white-space: nowrap;
            vertical-align: middle;
            -ms-touch-action: manipulation;
            touch-action: manipulation;
            cursor: pointer;
            -webkit-user-select: none;
            -moz-user-select: none;
            -ms-user-select: none;
            user-select: none;
            background-image: none;
            border: 1px solid transparent;
            border-radius: 4px;
        }

        a, a:focus, a:hover {
            color: #ff4246;
            font-weight: 500;
            outline: 0;
            text-decoration: none;
        }

        .store {
            display: inline-block;
            width: 155px;
            margin-right: 10px;
            margin-bottom: 0;
            transition: opacity .5s;
            height: 50px;
        }

        .underlay {
            height: 490px;
            margin-top: -448px;
        }

        .bg-grey {
            background-color: #f1f1f1 !important;
        }

        .bg-red {
            background-color: #ff4246 !important;
        }

        .bg-white {
            background-color: #fff !important;
        }

        .apps-available {
            color: #fff;
            margin: 20px 0;
        }

            .apps-available a {
                color: #fff;
            }

        .text-col {
            padding: 50px 50px 50px 90px;
        }

        .row h2 {
            font-size: 40px;
            margin-bottom: 25px;
        }

        .img-col {
            overflow: hidden;
        }

        .img-col {
            height: 400px;
        }

            .img-col img {
                position: absolute;
                bottom: 0;
            }

        .nopadding {
            padding 0 !important;
        }

        .plus-box {
            background-color: #ff4246;
            font-weight: 100;
            color: #fff !important;
            padding: 3px 10px;
            text-transform: uppercase;
            border-radius: 6px;
            margin-left: 3px;
        }

        .center {
            display: block;
            margin-left: auto;
            margin-right: auto;
            width: 50%;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="mainContent" runat="server">

    <div class="container-fluid">
        <div class="row">
            <p class="col-12 demo-content-title">Herramientas</p>
        </div>
        <div class="card">
            <div class="card-header">
                Vas A Necesitar Este Cronometro Para La Correcta Utilizaci&oacute;n De Los Programas De Ejercicios
            </div>
            <div class="card-body">
                <h5 class="card-title">SmartWOD Timer</h5>
                <p class="card-text">
                    Aplicación de temporizador simple, gratuita y fácil de usar para todos los entrenamientos funcionales comunes y de entrenamiento cruzado.
                </p>
                <ul class="list list--check  ">
                    <li class="list__item">Temporizadores para AMRAP, FOR TIME, EMOM y TABATA</li>
                    <li class="list__item">Contador redondo integrado y soporte de sonido motivador</li>
                    <li class="list__item">Seguimiento del progreso con el registro de entrenamiento</li>
                </ul>
                <div class="row  text-center">
                    <div class="col">
                        <p>
                            <a href="https://play.google.com/store/apps/details?id=net.smartwod.timer">
                                <img class="img-responsive store" src="https://assets.tvplayer.com/web/images/new-theme/google-play-md.png">
                            </a>
                        </p>
                    </div>
                    <div class="col">
                        <p>
                            <a href="https://itunes.apple.com/us/app/smartwod-timer-wod-timer/id1248966041">
                                <img class="img-responsive store" src="/images/Download_on_the_App_Store_Badge_ES_RGB_blk_100217.svg">
                            </a>
                        </p>
                    </div>
                </div>
                <div class="card-group">
                    <%--    <div class=" card-img-top">
                        <img class=" center " style="width: 50%" src="/images/SmartWOD%20Timer/smartwod_timer_middle.png" />
                    </div>--%>
                    <br />
                    <br />
                    <div class="card">
                        <img class="center card-img-top" style="width: 50%" src="/images/SmartWOD%20Timer/AMRAP.png" alt="Card image cap">
                        <div class="card-body">
                            <h5 class="card-title">AMRAP</h5>
                            <p class="card-text">Significa hacer &quot;tantas repeticiones como sea posible&quot; y es un formato perfecto para aumentar la intensidad, el acondicionamiento, la resistencia y la dureza mental de tus entrenamientos.</p>
                            <br />
                            <p class="card-text">Lo vas a encontrar en el cuadro principal, el ejemplo que ves a la derecha es un AMRAP que dura 12 minutos, apunta al final cuantas repeticiones o vueltas hiciste. El tiempo puede variar y tu debes programar el reloj dependiendo de la rutina.</p>
                        </div>
                        <div class="card-footer">
                            <small class="text-muted">Last updated 3 mins ago</small>
                        </div>
                    </div>
                    <div class="card">
                        <img class="center card-img-top" style="width: 50%" src="/images/SmartWOD%20Timer/EMOM.jpg" alt="Card image cap">
                        <div class="card-body">
                            <h5 class="card-title">EMOM</h5>
                            <p class="card-text">viene de las siglas Every Minute on the Minute. Es un tipo de entreno basado en realizar tantas repeticiones como sea posible de un ejercicio/s en concreto durante un periodo de tiempo de un minuto, luego el tiempo que haya sobrado de ese minuto, se toma como tiempo de descanso hasta volver a empezar otra ronda.</p>
                        </div>
                        <div class="card-footer">
                            <small class="text-muted">Last updated 3 mins ago</small>
                        </div>
                    </div>
                    <div class="card">
                        <img class="center card-img-top" style="width: 50%" src="/images/SmartWOD%20Timer/FORTIME.jpg" alt="Card image cap">
                        <div class="card-body">
                            <h5 class="card-title">FOR TIME</h5>
                            <p class="card-text">consiste en completar una serie de ejercicios o determinada cantidad de repeticiones y registrar el tiempo en que se realiza intentando realizarlo en el menor tiempo posible</p>
                            <p class="card-text">Esta modalidad la puedes utilizar en el Bloque principal, cuando aparece un WOD con RONDAS. &nbsp;Por ahora calcula en cuanto tiempo tu crees que puedes terminar el WOD, amedida que pasen las semanas y estes progresando ya las rutinas van a traer el tiempo en el que debes terminarla, &nbsp;Retate tu mismo.</p>

                        </div>
                        <div class="card-footer">
                            <small class="text-muted">Last updated 3 mins ago</small>
                        </div>
                    </div>
                    <div class="card">
                        <img class="center card-img-top" style="width: 50%" src="/images/SmartWOD%20Timer/TABATA.jpg" alt="Card image cap">
                        <div class="card-body">
                            <h5 class="card-title">TABATA</h5>
                            <p class="card-text">El m&eacute;todo Tabata es un entrenamiento intenso, con intervalos y de corta duraci&oacute;n. ... Es decir, el metodo Tabata consiste en realizar 8 series de 20 segundos cada una, con el mayor n&uacute;mero de repeticiones en este tiempo o las repeticiones que se te asignan, con 10 segundos de descanso entre ellas.</p>
                        </div>
                        <div class="card-footer">
                            <small class="text-muted">Last updated 3 mins ago</small>
                        </div>
                    </div>
                </div>
                <br />
                <br />


            </div>
        </div>

    </div>
 <br />

</asp:Content>
