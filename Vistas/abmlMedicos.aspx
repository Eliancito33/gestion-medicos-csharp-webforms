<%@ Page Title="" Language="C#" MasterPageFile="~/principal.Master" AutoEventWireup="true" CodeBehind="abmlMedicos.aspx.cs" Inherits="Vistas.AbmlMedicos" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h1>M&eacute;dicos</h1>
    <asp:Button ID="btnAgregarMedico" runat="server" OnClick="btnAgregarMedico_Click" Text="Agregar Nuevo Medico" />
    <asp:Button ID="btnModificarUsuario" runat="server" Text="Modificar Usuario y contrase&ntilde;a" OnClick="btnModificarUsuario_Click" />
    <br />
    <asp:Label ID="lbl_mensaje" runat="server"></asp:Label>

    <table id="bloqueAgregarMedico" runat="server" visible="false" class="form-table">
        <tr>
            <td>DNI </td>
            <td><asp:TextBox ID="txtDni" runat="server" MaxLength="8" /></td>
            <td>Especialidad</td>
            <td><asp:DropDownList ID="ddlEspecialidad" runat="server"><asp:ListItem></asp:ListItem></asp:DropDownList></td>
        </tr>
        <tr>
            <td>Nombre</td>
            <td><asp:TextBox ID="txtNombre" runat="server" /></td>
            <td>Apellido</td>
            <td><asp:TextBox ID="txtApellido" runat="server" /></td>
        </tr>
        <tr>
            <td>Sexo</td>
            <td>
                <asp:DropDownList ID="ddlSexo" runat="server">
                    <asp:ListItem Value="">--</asp:ListItem>
                    <asp:ListItem Value="M">Masculino</asp:ListItem>
                    <asp:ListItem Value="F">Femenino</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td>Fecha Nacimiento</td>
            <td><asp:TextBox ID="txtNacimiento" runat="server" TextMode="Date" /></td>
        </tr>
        <tr>
            <td>Provincia</td>
            <td><asp:DropDownList ID="ddlProvincia" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlProvincia_SelectedIndexChanged1"></asp:DropDownList></td>
            <td>Localidad</td>
            <td><asp:DropDownList ID="ddlLocalidad" runat="server" AutoPostBack="True" /></td>
        </tr>
        <tr>
            <td>Tel&eacute;fono</td>
            <td><asp:TextBox ID="txtTelefono" runat="server" /></td>
            <td>Correo</td>
            <td><asp:TextBox ID="txtCorreo" runat="server" /></td>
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
            <td>Direcci&oacute;n</td>
            <td><asp:TextBox ID="txtDireccion" runat="server"></asp:TextBox></td>
        </tr>
        <tr>
            <td>Dias de Atenci&oacute;n</td>
            <td>
                <asp:DropDownList ID="ddl_agregarDiasMedico" runat="server">
                    <asp:ListItem Value="">--</asp:ListItem>
                    <asp:ListItem Value="0">Lunes a Viernes</asp:ListItem>
                    <asp:ListItem Value="1">Martes a Sabados</asp:ListItem>
                    <asp:ListItem Value="2">Miercoles a Domingo</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td>Horarios</td>
            <td>
                <asp:DropDownList ID="ddl_agregarHorarioMedico" runat="server">
                    <asp:ListItem Value="">--</asp:ListItem>
                    <asp:ListItem Value="0">06:00 a 14:00</asp:ListItem>
                    <asp:ListItem Value="1">14:00 a 22:00</asp:ListItem>
                    <asp:ListItem Value="2">22:00 a 06:00</asp:ListItem>
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td>Usuario</td>
            <td><asp:TextBox ID="txtUsuario" runat="server"></asp:TextBox></td>
            <td>Contrase&ntilde;a</td>
            <td><asp:TextBox ID="txtContrasena" runat="server"></asp:TextBox></td>
        </tr>
        <tr>
            <td></td>
            <td></td>
            <td>Repita contrase&ntilde;a</td>
            <td>
                <asp:TextBox ID="txtContrasena2" runat="server"></asp:TextBox>
                <asp:CompareValidator ID="cv_Contrasenia" runat="server" ControlToCompare="txtContrasena2" ControlToValidate="txtContrasena" ErrorMessage="Las contraseñas deben ser iguales"></asp:CompareValidator>
            </td>
        </tr>
        <tr>
            <td><asp:Button ID="btnGuardarMedico" runat="server" Text="Guardar" OnClick="btnGuardarMedico_Click" /></td>
            <td><asp:Button ID="btnCancelar" runat="server" OnClick="btnCancelar_Click" Text="Cancelar" CssClass="btn-secondary" /></td>
        </tr>
    </table>

    <table id="bloqueModificarUsuario" runat="server" visible="false" class="form-table">
        <tr>
            <td>Legajo </td>
            <td>
                <asp:TextBox ID="txt_legajo_modificar" runat="server" MaxLength="8" />
                <asp:Button ID="btnBuscar" runat="server" OnClick="btnBuscar_Click" Text="Buscar" />
                <asp:Button ID="btnCancelarUsuario" runat="server" OnClick="btnCancelarUsuario_Click" Text="Cancelar" CssClass="btn-secondary" />
            </td>
        </tr>
        <tr>
            <td colspan="2">
                <asp:GridView ID="gvEditarUsuario" runat="server" AutoGenerateColumns="False" CssClass="gridview">
                    <Columns>
                        <asp:TemplateField HeaderText="Legajo">
                            <EditItemTemplate>
                                <asp:Label ID="Label2" runat="server" Text='<%# Bind("Legajo") %>'></asp:Label>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_legajoUsuario" runat="server" Text='<%# Bind("Legajo") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Usuario">
                            <ItemTemplate>
                                <asp:TextBox ID="txt_it_Usuario" runat="server" Text='<%# Bind("NombreUsuario") %>'></asp:TextBox>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Contrase&ntilde;a">
                            <ItemTemplate>
                                <asp:TextBox ID="txt_contrasena" runat="server" Text='<%# Bind("Contrasena") %>'></asp:TextBox>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
                <asp:Button ID="btnGuardarUsuario" runat="server" Text="Guardar" OnClick="btnGuardarUsuario_Click" Visible="false" />
            </td>
        </tr>
    </table>

    <asp:Label ID="lbl_Mensaje_busquedas" runat="server"></asp:Label>

    <div class="search-bar">
        <label>Buscar por Legajo:</label>
        <asp:TextBox ID="txtFiltrarLegajo" runat="server" />
        <asp:Button ID="btnBuscarLegajo" runat="server" OnClick="btnBuscarLegajo_Click" Text="Buscar" />
        <label>Buscar por Apellido:</label>
        <asp:TextBox ID="txtFiltrarApellido" runat="server"></asp:TextBox>
        <asp:Button ID="btnBuscarApellido" runat="server" OnClick="btnBuscarApellido_Click" Text="Buscar" />
        <label>Buscar por Nombre:</label>
        <asp:TextBox ID="txtFiltrarNombre" runat="server"></asp:TextBox>
        <asp:Button ID="btnBuscarNombre" runat="server" OnClick="btnBuscarNombre_Click" Text="Buscar" />
        <asp:Button ID="btnLimpiar" runat="server" OnClick="btnLimpiar_Click" Text="Limpiar" CssClass="btn-secondary" />
    </div>

    <div class="filter-bar">
        <div class="filter-group">
            <label>Sexo:</label>
            <asp:RadioButtonList ID="rbSexo" runat="server" AutoPostBack="True" OnSelectedIndexChanged="rbSexo_SelectedIndexChanged" RepeatDirection="Horizontal">
                <asp:ListItem Value="M">Masculinos</asp:ListItem>
                <asp:ListItem Value="F">Femenino</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        <div class="filter-group">
            <label>Estado:</label>
            <asp:RadioButtonList ID="rbEstado" runat="server" AutoPostBack="True" OnSelectedIndexChanged="rbEstado_SelectedIndexChanged" RepeatDirection="Horizontal">
                <asp:ListItem Value="-1">Todos</asp:ListItem>
                <asp:ListItem Value="1">Activos</asp:ListItem>
                <asp:ListItem Value="0">Inactivos</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        <div class="filter-group">
            <label>Especialidad:</label>
            <asp:RadioButtonList ID="rbEspecialidad" runat="server" AutoPostBack="True" OnSelectedIndexChanged="rbEspecialidad_SelectedIndexChanged" RepeatDirection="Horizontal">
                <asp:ListItem Value="Clinica Medica">Clinica Medica</asp:ListItem>
                <asp:ListItem Value="Pediatria">Pediatria</asp:ListItem>
                <asp:ListItem Value="Cardiologia">Cardiologia</asp:ListItem>
                <asp:ListItem Value="Dermatologia">Dermatologia</asp:ListItem>
                <asp:ListItem Value="Traumatologia">Traumatologia</asp:ListItem>
                <asp:ListItem Value="Ginecologia">Ginecologia</asp:ListItem>
            </asp:RadioButtonList>
        </div>
    </div>

    <asp:GridView ID="gvMedicos" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="DNI"
                    AllowPaging="True" PageSize="8"
                    CssClass="gridview"
                    OnPageIndexChanging="gvMedicos_PageIndexChanging"
                    OnRowUpdating="gvMedicos_RowUpdating"
                    OnRowEditing="gvMedicos_RowEditing"
                    OnRowCancelingEdit="gvMedicos_RowCancelingEdit"
                    OnRowDataBound="gvMedicos_RowDataBound"
                    EmptyDataText="No se encontraron medicos."
                    AutoGenerateEditButton="True">
                    <Columns>
                        <asp:TemplateField HeaderText="Legajo">
                            <EditItemTemplate>
                                <asp:Label ID="lbl_eit_legajo" runat="server" Text='<%# Bind("Legajo") %>'></asp:Label>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_legajo" runat="server" Text='<%# Bind("Legajo") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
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
                                <asp:TextBox ID="txt_eit_nombreMedico" runat="server" Text='<%# Bind("Nombre") %>'></asp:TextBox>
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
                        <asp:TemplateField HeaderText="Localidad">
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddl_eit_Localidad" runat="server"></asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_localidad" runat="server" Text='<%# Bind("Localidad") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Provincia">
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddl_eit_Provincia" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddl_eit_Provincia_SelectedIndexChanged"></asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_Provincia" runat="server" Text='<%# Bind("Provincia") %>'></asp:Label>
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
                        <asp:TemplateField HeaderText="Especialidad">
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddl_eit_especialidad" runat="server"></asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_especialidad" runat="server" Text='<%# Bind("Especialidad") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Dias de Atencion">
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddl_eit_diasAtencion" runat="server">
                                    <asp:ListItem Value="0">Lunes a Viernes</asp:ListItem>
                                    <asp:ListItem Value="1">Martes a Sabados</asp:ListItem>
                                    <asp:ListItem Value="2">Miercoles a Domingo</asp:ListItem>
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_diasAtencion" runat="server"
                                   Text='<%# Convert.ToInt32(Eval("DiasAtencion")) == 0 ? "Lunes a Viernes" :
                                             Convert.ToInt32(Eval("DiasAtencion")) == 1 ? "Martes a Sabados" :
                                             Convert.ToInt32(Eval("DiasAtencion")) == 2 ? "Miercoles a Domingo" : "" %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Horarios">
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddl_eit_horarioAtencion" runat="server">
                                    <asp:ListItem Value="0">06:00 a 14:00</asp:ListItem>
                                    <asp:ListItem Value="1">14:00 a 22:00</asp:ListItem>
                                    <asp:ListItem Value="2">22:00 a 06:00</asp:ListItem>
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="lbl_it_horariosAtencion" runat="server" Text='<%#
                                             Convert.ToInt32(Eval("HorarioAtencion")) == 0 ? "06:00 a 14:00" :
                                             Convert.ToInt32(Eval("HorarioAtencion")) == 1 ? "14:00 a 22:00" :
                                             Convert.ToInt32(Eval("HorarioAtencion")) == 2 ? "22:00 a 06:00" : "" %>'></asp:Label>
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
