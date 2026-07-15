using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Datos;
using Entidades;
using System.Data;

namespace Negocio {
    public class NegocioTurno {
        DaoTurno daoTurno = new DaoTurno();

        public bool agregarTurno(Turno t) {
            if (daoTurno.existeTurnoMedico(t.getLegajo(), t.getFecha(), t.getHorarioInicio())) {
                return false;
            }
            return daoTurno.agregarTurno(t);
        }

        public DataTable getTurnosPorMedico(int legajo) {
            return daoTurno.getTurnosPorMedico(legajo);
        }

        public bool existeTurnoMedico(int legajo, string fecha, int horario) {
            return daoTurno.existeTurnoMedico(legajo, fecha, horario);
        }
        public bool actualizarTurno(int idTurno, bool asistencia, string observacion) {
            return daoTurno.actualizarTurno(idTurno, asistencia, observacion);
        }
    }
}
