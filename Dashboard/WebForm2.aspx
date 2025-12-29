<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="WebForm2.aspx.vb" Inherits="Dashboard.WebForm2" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
    <script>
        function operaciones(op) {
            var ops = {
                link: function sumarNumeros(n1) {
                    const regExp = /^.*(youtu.be\/|v\/|u\/\w\/|embed\/|watch\?v=|&v=)([^#&?]*).*/;
                    const match = n1.match(regExp);
                    return (match && match[2].length === 11)
                      ? match[2]
                      : null;
                },
            };
            var num1 = document.getElementById("num1").value;
            switch (op) {
                case 'link':
                    var resultado = ops.link(num1);
                    document.getElementById('resultado').value = resultado
                    break;
            }

        }
        a = 1;
        b = 1;
        c = 1;
        d = 1;
        function check1() {
            o = document.getElementById('opt1');
            if (o.value == 'Y1') {
                a++;
                if (a % 2 == 0)
                    document.getElementById("link1").value = document.getElementById("resultado").value;
                else
                    document.getElementById("link1").value = "";
            }
        }
        function check2() {
            o = document.getElementById('opt2');
            if (o.value == 'Y2') {
                b++;
                if (b % 2 == 0)
                    document.getElementById("link2").value = document.getElementById("resultado").value;
                else
                    document.getElementById("link2").value = "";
            }
        }
        function check3() {
            o = document.getElementById('opt3');
            if (o.value == 'Y3') {
                c++;
                if (c % 2 == 0)
                    document.getElementById("link3").value = document.getElementById("resultado").value;
                else
                    document.getElementById("link3").value = "";
            }
        }
            function check4() {
                o = document.getElementById('opt4');
                if (o.value == 'Y4') {
                    d++;
                    if (d % 2 == 0)
                        document.getElementById("link4").value = document.getElementById("resultado").value;
                    else
                        document.getElementById("link4").value = "";
                }
            }
        
    </script>



</head>
<body>
    <form id="form1" runat="server">
        <div>
            Link de YouTube:
            <input id="num1" type="text" />
            Recortar:
            <input id="resultado" style="color: green;" type="text" />
            <br />
            <br />
            <br />
            <br />

            <input id="link1" type="text" />
            <input type="checkbox" name="opt1" id="opt1" value="Y1" onclick="check1()" />

            <input id="link2" type="text" />
            <input type="checkbox" name="opt2" id="opt2" value="Y2" onclick="check2()" />

            <input id="link3" type="text" />
            <input type="checkbox" name="opt3" id="opt3" value="Y3" onclick="check3()" />

            <input id="link4" type="text" />
            <input type="checkbox" name="opt4" id="opt4" value="Y4" onclick="check4()" />

            <br />
            <br />
            <input type="button" value="generar" onclick="operaciones('link'); return false;" /><br />
        </div>
    </form>

</body>
</html>
