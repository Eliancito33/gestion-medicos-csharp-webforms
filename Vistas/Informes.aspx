<%@ Page Title="" Language="C#" MasterPageFile="~/principal.Master" AutoEventWireup="true" CodeBehind="Informes.aspx.cs" Inherits="Vistas.Informes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<h1>Informes</h1>

<asp:Label ID="lblUsuario" runat="server" style="display:block; margin-bottom:12px;"></asp:Label>

<div class="card">
    <table class="form-table">
        <tr>
            <td>Seleccione Informe:</td>
            <td>
                <asp:DropDownList ID="ddlTipoInforme" runat="server">
                    <asp:ListItem Value="Asistencia">Asistencia de pacientes</asp:ListItem>
                    <asp:ListItem Value="Especialidad">Turnos por especialidad</asp:ListItem>
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td>Desde:</td>
            <td><asp:TextBox ID="txtFechaDesde" runat="server" TextMode="Date"></asp:TextBox></td>
            <td>Hasta:</td>
            <td><asp:TextBox ID="txtFechaHasta" runat="server" TextMode="Date"></asp:TextBox></td>
        </tr>
        <tr>
            <td colspan="4">
                <asp:Button ID="btnGenerarInforme" runat="server" Text="Generar Informe" OnClick="btnGenerarInforme_Click" />
            </td>
        </tr>
    </table>

    <asp:Label ID="lblResultado" runat="server" CssClass="lbl-message lbl-success"></asp:Label>

    <asp:GridView ID="gvInforme" runat="server" AutoGenerateColumns="true" CssClass="gridview">
    </asp:GridView>
</div>

<a href="HomeAdmin.aspx" class="back-link">&larr; Volver al men&uacute;</a>
</asp:Content>
