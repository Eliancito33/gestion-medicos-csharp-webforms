<%@ Page Title="" Language="C#" MasterPageFile="~/principal.Master" AutoEventWireup="true" CodeBehind="abmlPacientes.aspx.cs" Inherits="Vistas.AbmlPacientes" %>

<asp:Content ID="Content3" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h1>Pacientes</h1>

    <asp:Button ID="btnAgregarPaciente" runat="server" OnClick="btnAgregarPaciente_Click" Text="Agregar Nuevo Paciente" />
    <asp:Label ID="lblMensaje" runat="server"></asp:Label>

    <table id="bloqueAgregarPaciente" runat="server" visible="false" class="form-table">
        <tr>
            <td>DNI</td>
            <td><asp:TextBox ID="txtDni" runat="server" MaxLength="8" /></td>
            <td>Sexo</td>
            <td>
                <asp:DropDownList ID="ddlSexo" runat="server">
                    <asp:ListItem Value="">--</asp:ListItem>
                    <asp:ListItem Value="M">Masculino</asp:ListItem>
                    <asp:ListItem Value="F">Femenino</asp:ListItem>
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td>Apellido</td>
            <td><asp:TextBox ID="txtApellido" runat="server" /></td>
            <td>Nombre</td>
            <td><asp:TextBox ID="txtNombre" runat="server" /></td>
        </tr>
        <tr>
            <td>Nacionalidad</td>
            <td>
                <asp:DropDownList ID="ddlNacionalidad" runat="server">
                    <asp:ListItem>Argentina</asp:ListItem>
                    <asp:ListItem>Chile</asp:ListItem>
                    <asp:ListItem>Paraguay</asp:ListItem>
                    <asp:ListItem>Bolivia</asp:ListItem>
                    <asp:ListItem>Uruguay</asp:ListItem>
                    <asp:ListItem>Brasil</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td>Fecha Nac.</td>
            <td><asp:TextBox ID="txtNacimiento" runat="server" TextMode="Date" /></td>
        </tr>
        <tr>
            <td>Direcci&oacute;n</td>
            <td><asp:TextBox ID="txtDireccion" runat="server" /></td>
            <td>Provincia</td>
            <td><asp:DropDownList ID="ddlProvincia" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlProvincia_SelectedIndexChanged" /></td>
        </tr>
        <tr>
            <td>Localidad</td>
            <td><asp:DropDownList ID="ddlLocalidad" runat="server" /></td>
            <td>Correo</td>
            <td><asp:TextBox ID="txtCorreo" runat="server" TextMode="Email" /></td>
        </tr>
        <tr>
            <td>Tel&eacute;fono</td>
            <td><asp:TextBox ID="txtTelefono" runat="server" /></td>
            <td></td>
            <td>
                <asp:Button ID="btnAgregar" runat="server" Text="Agregar" OnClick="btnAgregar_Click" />
                <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" OnClick="btnCancelar_Click" CssClass="btn-secondary" />
            </td>
        </tr>
    </table>

    <asp:Label ID="lbl_Mensaje_BusquedasP" runat="server"></asp:Label>

    <div class="search-bar">
        <label>Buscar por DNI:</label>
        <asp:TextBox ID="txtBuscarPorDni" runat="server" />
        <asp:Button ID="btnBuscarPoDni" runat="server" OnClick="btnBuscarPoDni_Click" Text="Buscar" />
        <label>Buscar por Nombre:</label>
        <asp:TextBox ID="txtBuscarPorNombre" runat="server"></asp:TextBox>
        <asp:Button ID="btnBuscarNombre" runat="server" OnClick="btnBuscarNombre_Click" Text="Buscar" />
        <label>Buscar por Apellido:</label>
        <asp:TextBox ID="txtBuscarApellido" runat="server"></asp:TextBox>
        <asp:Button ID="btnBuscarApellido" runat="server" OnClick="btnBuscarPorApellido_Click" Text="Buscar" />
        <asp:Button ID="btnLimpiarP" runat="server" OnClick="btnLimpiarP_Click" Text="Limpiar" CssClass="btn-secondary" />
    </div>

    <div class="filter-bar">
        <div class="filter-group">
            <label>Sexo:</label>
            <asp:RadioButtonList ID="rdFiltrarSexoP" runat="server" AutoPostBack="True" OnSelectedIndexChanged="rdFiltrarSexoP_SelectedIndexChanged" RepeatDirection="Horizontal">
                <asp:ListItem Value="M">Masculino</asp:ListItem>
                <asp:ListItem Value="F">Femenino</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        <div class="filter-group">
            <label>Estado:</label>
            <asp:RadioButtonList ID="rdFiltrarEstadoP" runat="server" AutoPostBack="True" OnSelectedIndexChanged="rdFiltrarEstadoP_SelectedIndexChanged" RepeatDirection="Horizontal">
                <asp:ListItem Value="-1">Todos</asp:ListItem>
                <asp:ListItem Value="1">Activos</asp:ListItem>
                <asp:ListItem Value="0">Inactivos</asp:ListItem>
            </asp:RadioButtonList>
        </div>
    </div>

    <asp:GridView ID="gvPacientes" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="DNI"
                    AllowPaging="True" PageSize="8"
                    CssClass="gridview"
                    OnPageIndexChanging="gvPacientes_PageIndexChanging"
                    EmptyDataText="No se encontraron pacientes."
                    AutoGenerateEditButton="True"
                    OnRowCancelingEdit="gvPacientes_RowCancelingEdit"
                    OnRowEditing="gvPacientes_RowEditing"
                    OnRowUpdating="gvPacientes_RowUpdating"
                    OnRowDataBound="gvPacientes_RowDataBound">
                    <Columns>
                        <asp:TemplateField HeaderText="DNI">
                            <EditItemTemplate>
                                <asp:Label ID="lbl_eit_DNI" runat="server" Text='<%# Bind("DNI") %>'></asp:Label>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_DNI" runat="server" Text='<%# Bind("DNI") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Nombre">
                            <EditItemTemplate>
                                <asp:TextBox ID="txt_eit_nombrePaciente" runat="server" Text='<%# Bind("Nombre") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_Nombre" runat="server" Text='<%# Bind("Nombre") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Apellido">
                            <EditItemTemplate>
                                <asp:TextBox ID="txt_eit_apellido" runat="server" Text='<%# Bind("Apellido") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_Apellido" runat="server" Text='<%# Bind("Apellido") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Sexo">
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddl_eit_Sexo" runat="server" SelectedValue='<%# Bind("Sexo") %>'>
                                    <asp:ListItem>--</asp:ListItem>
                                    <asp:ListItem Value="M">Masculino</asp:ListItem>
                                    <asp:ListItem Value="F">Femenino</asp:ListItem>
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_Sexo" runat="server" Text='<%# Bind("Sexo") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Nacionalidad">
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddl_eit_nacionalidad" runat="server">
                                    <asp:ListItem>Argentino</asp:ListItem>
                                    <asp:ListItem>Chileno</asp:ListItem>
                                    <asp:ListItem>Paraguayo</asp:ListItem>
                                    <asp:ListItem>Boliviano</asp:ListItem>
                                    <asp:ListItem>Uruguayo</asp:ListItem>
                                    <asp:ListItem>Brasilero</asp:ListItem>
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_Nacionalidad" runat="server" Text='<%# Bind("Nacionalidad") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Fecha Nac.">
                            <EditItemTemplate>
                                <asp:TextBox ID="text_eit_Nacimiento" runat="server" TextMode="Date" Text='<%# Bind("FechaNacimiento", "{0:yyyy-MM-dd}") %>' />
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl__it_fechaNac" runat="server" Text='<%# Eval("FechaNacimiento", "{0:dd/MM/yyyy}") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Direccion">
                            <EditItemTemplate>
                                <asp:TextBox ID="text_eit_Direccion" runat="server" Text='<%# Bind("Direccion") %>' />
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_Direccion" runat="server" Text='<%# Bind("Direccion") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Correo">
                            <EditItemTemplate>
                                <asp:TextBox ID="txt_eit_Correo" runat="server" TextMode="Email" Text='<%# Bind("CorreoElectronico") %>' />
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_mail" runat="server" Text='<%# Bind("CorreoElectronico") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Telefono">
                            <EditItemTemplate>
                                <asp:TextBox ID="txt_eit_Telefono" runat="server" Text='<%# Bind("Telefono") %>' />
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_Telefono" runat="server" Text='<%# Bind("Telefono") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Provincia">
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddl_eit_Provincia" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddl_eit_Provincia_SelectedIndexChanged">
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_Provincia" runat="server" Text='<%# Bind("Provincia") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Localidad">
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddl_eit_Localidad" runat="server">
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_localidad" runat="server" Text='<%# Bind("Localidad") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Estado">
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddl_eit_estado" runat="server">
                                    <asp:ListItem Text="Activo" Value="True"></asp:ListItem>
                                    <asp:ListItem Text="Inactivo" Value="False"></asp:ListItem>
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lblEstado" runat="server" Text='<%# (Convert.ToBoolean(Eval("Estado")) ? "Activo" : "Inactivo") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

    <a href="HomeAdmin.aspx" class="back-link">&larr; Volver al men&uacute;</a>
</asp:Content>
