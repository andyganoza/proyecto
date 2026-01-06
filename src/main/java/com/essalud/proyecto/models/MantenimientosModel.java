package com.essalud.proyecto.models;

import java.sql.CallableStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import com.essalud.proyecto.beans.Mantenimiento;
import com.essalud.proyecto.beans.Tecnico;
import com.essalud.proyecto.utilitarios.Conexion;

public class MantenimientosModel extends Conexion {

    private CallableStatement cs;
    private ResultSet rs;

    public List<Mantenimiento> listarMantenimientos() {
        List<Mantenimiento> lista = new ArrayList<>();
        try {
            abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_listarMantenimientos() }");
            rs = cs.executeQuery();
            while (rs.next()) {
                Mantenimiento m = new Mantenimiento();
                m.setIdMantenimiento(rs.getInt("idmantenimiento"));
                m.setTipoIncidencia(rs.getString("tipo_incidencia"));
                m.setDescripcion(rs.getString("descripcion"));
                m.setUbicacion(rs.getString("ubicacion"));
                m.setEstado(rs.getString("estado"));
                int tid = rs.getInt("tecnicos_idtecnico");
                if (rs.wasNull()) m.setTecnicoId(null); else m.setTecnicoId(tid);
                m.setTecnicoNombre(rs.getString("tecnico_nombre"));
                m.setFechaRegistro(rs.getTimestamp("fecha_registro"));
                m.setFechaAtencion(rs.getTimestamp("fecha_atencion"));
                m.setFechaFinalizacion(rs.getTimestamp("fecha_finalizacion"));
                lista.add(m);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        } finally {
            cerrarConexion();
        }
        return lista;
    }

    public Mantenimiento obtenerMantenimiento(int id) {
        Mantenimiento m = null;
        try {
            abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_obtenerMantenimiento(?) }");
            cs.setInt(1, id);
            rs = cs.executeQuery();
            if (rs.next()) {
                m = new Mantenimiento();
                m.setIdMantenimiento(rs.getInt("idmantenimiento"));
                m.setTipoIncidencia(rs.getString("tipo_incidencia"));
                m.setDescripcion(rs.getString("descripcion"));
                m.setUbicacion(rs.getString("ubicacion"));
                m.setEstado(rs.getString("estado"));
                int tid = rs.getInt("tecnicos_idtecnico");
                if (rs.wasNull()) m.setTecnicoId(null); else m.setTecnicoId(tid);
                m.setFechaRegistro(rs.getTimestamp("fecha_registro"));
                m.setFechaAtencion(rs.getTimestamp("fecha_atencion"));
                m.setFechaFinalizacion(rs.getTimestamp("fecha_finalizacion"));
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        } finally {
            cerrarConexion();
        }
        return m;
    }

    public List<Mantenimiento> buscarMantenimientos(String texto) {
        List<Mantenimiento> lista = new ArrayList<>();
        try {
            abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_buscarMantenimientos(?) }");
            cs.setString(1, texto);
            rs = cs.executeQuery();
            while (rs.next()) {
                Mantenimiento m = new Mantenimiento();
                m.setIdMantenimiento(rs.getInt("idmantenimiento"));
                m.setTipoIncidencia(rs.getString("tipo_incidencia"));
                m.setDescripcion(rs.getString("descripcion"));
                m.setUbicacion(rs.getString("ubicacion"));
                m.setEstado(rs.getString("estado"));
                int tid = rs.getInt("tecnicos_idtecnico");
                if (rs.wasNull()) m.setTecnicoId(null); else m.setTecnicoId(tid);
                m.setTecnicoNombre(rs.getString("tecnico_nombre"));
                m.setFechaRegistro(rs.getTimestamp("fecha_registro"));
                lista.add(m);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        } finally {
            cerrarConexion();
        }
        return lista;
    }

    public boolean validarMantenimiento(Mantenimiento m) {
        if (m.getTipoIncidencia() == null || m.getTipoIncidencia().isBlank()) return false;
        if (m.getDescripcion() == null || m.getDescripcion().isBlank()) return false;
        if (m.getUbicacion() == null || m.getUbicacion().isBlank()) return false;
        return true;
    }

    public int insertarMantenimiento(Mantenimiento m) {
        int filas = 0;
        try {
            abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_insertarMantenimiento(?,?,?,?,?) }");
            cs.setString(1, m.getTipoIncidencia());
            cs.setString(2, m.getDescripcion());
            cs.setString(3, m.getUbicacion());
            cs.setString(4, m.getEstado());
            if (m.getTecnicoId() == null) cs.setNull(5, java.sql.Types.INTEGER); else cs.setInt(5, m.getTecnicoId());
            filas = cs.executeUpdate();
        } catch (SQLException ex) {
            ex.printStackTrace();
            filas = 0;
        } finally {
            cerrarConexion();
        }
        return filas;
    }

    public int actualizarMantenimiento(Mantenimiento m) {
        int filas = 0;
        try {
            abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_actualizarMantenimiento(?,?,?,?,?,?) }");
            cs.setInt(1, m.getIdMantenimiento());
            cs.setString(2, m.getTipoIncidencia());
            cs.setString(3, m.getDescripcion());
            cs.setString(4, m.getUbicacion());
            cs.setString(5, m.getEstado());
            if (m.getTecnicoId() == null) cs.setNull(6, java.sql.Types.INTEGER); else cs.setInt(6, m.getTecnicoId());
            filas = cs.executeUpdate();
        } catch (SQLException ex) {
            ex.printStackTrace();
            filas = 0;
        } finally {
            cerrarConexion();
        }
        return filas;
    }

    public int eliminarMantenimiento(int id) {
        int filas = 0;
        try {
            abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_eliminarMantenimiento(?) }");
            cs.setInt(1, id);
            filas = cs.executeUpdate();
        } catch (SQLException ex) {
            ex.printStackTrace();
            filas = 0;
        } finally {
            cerrarConexion();
        }
        return filas;
    }

    // Trae técnicos activos para el combo (usa la misma estructura Tecnico bean)
    public List<Tecnico> listarTecnicosActivos() {
        List<Tecnico> lista = new ArrayList<>();
        try {
            abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_listarTecnicosActivos() }");
            rs = cs.executeQuery();
            while (rs.next()) {
                Tecnico t = new Tecnico();
                t.setIdTecnico(rs.getInt("idtecnico"));
                t.setCodigoTecnico(rs.getString("codigo_tecnico"));
                t.setNombrePila(rs.getString("nombre_pila"));
                t.setNombreCompleto(rs.getString("nombre_completo"));
                lista.add(t);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        } finally {
            cerrarConexion();
        }
        return lista;
    }
}