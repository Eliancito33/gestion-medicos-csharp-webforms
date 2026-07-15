<%@ Page Title="" Language="C#" MasterPageFile="~/principal.Master" AutoEventWireup="true" CodeBehind="HomeAdmin.aspx.cs" Inherits="Vistas.HomeAdmin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1><asp:Label ID="lblBienvenida" runat="server" Text="Bienvenido administrador"></asp:Label></h1>
    <div class="menu-grid">
        <a href="abmlMedicos.aspx" class="menu-card"><h3>Ir a Médicos</h3></a>
        <a href="asignarTurnos.aspx" class="menu-card"><h3>Ir a Turnos</h3></a>
        <a href="abmlPacientes.aspx" class="menu-card"><h3>Ir a Pacientes</h3></a>
        <a href="Informes.aspx" class="menu-card"><h3>Ir a Informes</h3></a>
    </div>
</asp:Content>
