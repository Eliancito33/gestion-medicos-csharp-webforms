<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="Vistas.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Iniciar Sesión - Clínica Médica</title>
    <link rel="stylesheet" type="text/css" href="Style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <div class="login-card">
                <h1>Iniciar Sesión</h1>
                <table class="form-table">
                    <tr>
                        <td><asp:Label ID="lblUsuario" runat="server" Text="Usuario"></asp:Label></td>
                        <td><asp:TextBox ID="txtUsuario" runat="server"></asp:TextBox></td>
                    </tr>
                    <tr>
                        <td><asp:Label ID="lblContrasenia" runat="server" Text="Contraseña"></asp:Label></td>
                        <td><asp:TextBox ID="txtContrasenia" runat="server" TextMode="Password"></asp:TextBox></td>
                    </tr>
                </table>
                <asp:Button ID="btnIniciarSesion" runat="server" Text="Iniciar Sesion" CausesValidation="false" OnClick="btnIniciarSesion_Click" CssClass="btn btn-login" />
                <asp:Label ID="lblMensaje" runat="server" Visible="False" CssClass="lbl-error"></asp:Label>
            </div>
        </div>
    </form>
</body>
</html>
