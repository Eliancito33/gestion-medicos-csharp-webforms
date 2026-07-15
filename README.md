# 🏥 Sistema de Gestión de Clínica - Trabajo Práctico Integrador

Este es un proyecto de software para la gestión de una clínica médica, desarrollado en **C#** utilizando **ASP.NET WebForms (.NET Framework 4.7.2)** y **SQL Server**. El proyecto está estructurado siguiendo una rigurosa **arquitectura en capas (N-Tier)**, lo que facilita el mantenimiento, la escalabilidad y la separación de responsabilidades.

---

## 📂 Estructura del Proyecto (Arquitectura en Capas)

La solución está organizada en las siguientes capas de desarrollo:

1. **`Vistas` (Capa de Presentación):**
   - Contiene las páginas web (`.aspx`) y su lógica de control asociada (Code-behind `.aspx.cs`).
   - Implementa la interfaz de usuario para administradores y médicos, incluyendo inicio de sesión, ABML de pacientes y médicos, asignación de turnos e informes estadísticos.
   - Cuenta con una página maestra (`principal.Master`) para mantener la coherencia del diseño visual.

2. **`Negocio` (Capa de Lógica de Negocio - BLL):**
   - Sirve como intermediario entre la capa de presentación y la de acceso a datos.
   - Aplica las reglas de negocio, validaciones y procesamientos lógicos antes de persistir o retornar información.

3. **`Datos` (Capa de Acceso a Datos - DAL):**
   - Encargada de la comunicación directa con la base de datos SQL Server.
   - Utiliza la clase centralizada `AccesoDatos.cs` para la ejecución de consultas de selección, acciones y procedimientos almacenados (`Stored Procedures`).
   - Sigue el patrón DAO (Data Access Object) para cada entidad (ej. `DaoPaciente.cs`, `DaoMedico.cs`).

4. **`Entidades` (Capa de Dominio/Modelos):**
   - Define los objetos de negocio o entidades (ej. `Paciente.cs`, `Medico.cs`, `Usuario.cs`, `Turno.cs`).
   - Estas clases actúan como contenedores de datos que fluyen transversalmente a través de todas las capas del sistema.

---

## 🛠️ Tecnologías Utilizadas

- **Lenguaje:** C# (.NET Framework 4.7.2)
- **Tecnología Web:** ASP.NET WebForms, HTML5, CSS3, JavaScript
- **Base de Datos:** Microsoft SQL Server
- **Entorno de Desarrollo:** Visual Studio 2022 (Soporte para formato de solución `.slnx`)

---

## 💾 Configuración de la Base de Datos

En la raíz del proyecto se encuentra el archivo **`SQLQueryBDClinica.sql`**, el cual contiene todo el script necesario para:

1. Crear la base de datos `BDClinica`.
2. Generar las tablas necesarias (`PACIENTE`, `MEDICO`, `USUARIO`, `TURNO`, `ESPECIALIDAD`, `PROVINCIA`, `LOCALIDAD`, etc.).
3. Insertar registros de prueba.
4. Crear los procedimientos almacenados (`SP_AgregarPaciente`, `SP_ActualizarPaciente`, etc.).

### Pasos para restaurar la base de datos:

1. Abra **SQL Server Management Studio (SSMS)**.
2. Conéctese a su motor de base de datos local.
3. Abra el archivo `SQLQueryBDClinica.sql` y ejecútelo por completo.

---

## 🔌 Configuración de la Cadena de Conexión (Connection String)

Para facilitar el trabajo colaborativo sin generar conflictos entre los diferentes entornos de desarrollo locales de los programadores, la cadena de conexión se encuentra desacoplada y se lee dinámicamente desde el archivo **`Web.config`** en la capa de `Vistas`.

### ¿Cómo configurarlo en tu máquina local?

Simplemente abre el archivo `Vistas/Web.config` y edita el atributo `connectionString` de la etiqueta `<connectionStrings>` según el nombre de tu servidor local:

```xml
<connectionStrings>
  <add name="BDClinica"
       connectionString="Data Source=TU_SERVIDOR_LOCAL;Initial Catalog=BDClinica;Integrated Security=True"
       providerName="System.Data.SqlClient" />
</connectionStrings>
```

_Nota: Si no se define una cadena de conexión en el `Web.config`, el sistema utilizará por defecto `localhost\SQLEXPRESS` como fallback de seguridad en la clase `AccesoDatos.cs`._

---

## 🚀 Cómo Ejecutar el Proyecto

1. Clone este repositorio o descargue el archivo ZIP.
2. Asegúrese de haber restaurado la base de datos siguiendo los pasos anteriores.
3. Abra la solución haciendo doble clic en el archivo **`TPINT_GRUPO_18_PR3.slnx`** en Visual Studio 2022.
4. Establezca el proyecto **`Vistas`** como proyecto de inicio (clic derecho sobre `Vistas` > _Set as Startup Project_).
5. Compile la solución y presione **F5** o el botón de ejecución para iniciar la aplicación en su navegador local.
