<%@ Page Title="" Language="C#" MasterPageFile="~/principal.Master" AutoEventWireup="true" CodeBehind="asignarTurnos.aspx.cs" Inherits="Vistas.AsignarTurnos" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <h1>Asignaci&oacute;n de Turnos</h1>
    <div class="card">
        <table class="form-table">
            <tr>
                <td>Especialidad:</td>
                <td>
                    <asp:DropDownList ID="ddlEspecialidad" runat="server"
                        AutoPostBack="true"
                        OnSelectedIndexChanged="ddlEspecialidad_SelectedIndexChanged">
                    </asp:DropDownList>
                </td>
                <td>D&iacute;a:</td>
                <td>
                    <asp:TextBox ID="txtDiaTurno" runat="server" TextMode="Date"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>M&eacute;dico:</td>
                <td>
                    <asp:DropDownList ID="ddlMedico" runat="server">
                    </asp:DropDownList>
                </td>
                <td>Horario:</td>
                <td>
                    <asp:DropDownList ID="ddlHorario" runat="server">
                        <asp:ListItem Value="1">08:00 - 09:00</asp:ListItem>
                        <asp:ListItem Value="2">09:00 - 10:00</asp:ListItem>
                        <asp:ListItem Value="3">10:00 - 11:00</asp:ListItem>
                        <asp:ListItem Value="4">11:00 - 12:00</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td>DNI Paciente:</td>
                <td>
                    <asp:TextBox ID="txtDniPaciente" runat="server"></asp:TextBox>
                </td>
                <td></td>
                <td></td>
            </tr>
            <tr>
                <td>
                    <asp:Button ID="btnAsignarTurno" runat="server" Text="Asignar turno" OnClick="btnAsignarTurno_Click" />
                </td>
                <td colspan="3">
                    <asp:Label ID="lblMensaje" runat="server"></asp:Label>
                </td>
            </tr>
        </table>
    </div>
    <a href="HomeAdmin.aspx" class="back-link">&larr; Volver al men&uacute;</a>
</asp:Content>
