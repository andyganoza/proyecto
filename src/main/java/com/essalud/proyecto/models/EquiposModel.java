package com.essalud.proyecto.models;

import java.sql.CallableStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import com.essalud.proyecto.beans.Equipo;
import com.essalud.proyecto.beans.Tecnico;
import com.essalud.proyecto.utilitarios.Conexion;

public class EquiposModel extends Conexion {

    private CallableStatement cs;
    private ResultSet rs;

    public List<Equipo> listarEquipos() {
        List<Equipo> lista = new ArrayList<>();
        try {
            abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_listarEquipos() }");
            rs = cs.executeQuery();
            while (rs.next()) {
                Equipo e = new Equipo();
                e.setIdEquipo(rs.getInt("idequipo"));
                e.setCodInventario(rs.getString("cod_inventario"));
                e.setDescripcion(rs.getString("descripcion"));
                e.setMarca(rs.getString("marca"));
                e.setModelo(rs.getString("modelo"));
                e.setSerie(rs.getString("serie"));
                e.setTipo(rs.getString("tipo"));
                e.setUbicacion(rs.getString("ubicacion"));
                e.setEstado(rs.getString("estado"));
                int tid = rs.getInt("tecnicos_idtecnico");
                if (rs.wasNull()) e.setTecnicoId(null); else e.setTecnicoId(tid);
                e.setTecnicoNombre(rs.getString("tecnico_nombre"));
                e.setFechaRegistro(rs.getTimestamp("fecha_registro"));
                lista.add(e);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        } finally {
            cerrarConexion();
        }
        return lista;
    }

    public Equipo obtenerEquipo(int id) {
        Equipo e = null;
        try {
            abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_obtenerEquipo(?) }");
            cs.setInt(1, id);
            rs = cs.executeQuery();
            if (rs.next()) {
                e = new Equipo();
                e.setIdEquipo(rs.getInt("idequipo"));
                e.setCodInventario(rs.getString("cod_inventario"));
                e.setDescripcion(rs.getString("descripcion"));
                e.setMarca(rs.getString("marca"));
                e.setModelo(rs.getString("modelo"));
                e.setSerie(rs.getString("serie"));
                e.setTipo(rs.getString("tipo"));
                e.setUbicacion(rs.getString("ubicacion"));
                e.setEstado(rs.getString("estado"));
                int tid = rs.getInt("tecnicos_idtecnico");
                if (rs.wasNull()) e.setTecnicoId(null); else e.setTecnicoId(tid);
                e.setFechaRegistro(rs.getTimestamp("fecha_registro"));
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        } finally {
            cerrarConexion();
        }
        return e;
    }
    
    public List<Equipo> buscarEquipos(String texto) {
        List<Equipo> lista = new ArrayList<>();
        try {
            abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_buscarEquipos(?) }");
            cs.setString(1, texto);
            rs = cs.executeQuery();
            while (rs.next()) {
                Equipo e = new Equipo();
                // mismo mapeo
                lista.add(e);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        } finally {
            cerrarConexion();
        }
        return lista;
    }
    public boolean validarEquipo(Equipo e) {
        if (e.getCodInventario() == null || e.getCodInventario().isBlank()) return false;
        if (e.getDescripcion() == null || e.getDescripcion().isBlank()) return false;
        if (e.getEstado() == null) return false;
        return true;
    }

    
    public Tecnico obtenerTecnico(int id) {
        Tecnico t = null;
        try {
            abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_obtenerTecnico(?) }");
            cs.setInt(1, id);
            rs = cs.executeQuery();
            if (rs.next()) {
                t = new Tecnico();
                t.setIdTecnico(rs.getInt("idtecnico"));
                t.setCodigoTecnico(rs.getString("codigo_tecnico"));
                t.setNombreCompleto(rs.getString("nombre_completo"));
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        } finally {
            cerrarConexion();
        }
        return t;
    }

    

    public int insertarEquipo(Equipo e) {
        int filas = 0;
        try {
            abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_insertarEquipo(?,?,?,?,?,?,?,?,?) }");
            cs.setString(1, e.getCodInventario());
            cs.setString(2, e.getDescripcion());
            cs.setString(3, e.getMarca());
            cs.setString(4, e.getModelo());
            cs.setString(5, e.getSerie());
            cs.setString(6, e.getTipo());
            cs.setString(7, e.getUbicacion());
            cs.setString(8, e.getEstado());
            if (e.getTecnicoId() == null) cs.setNull(9, java.sql.Types.INTEGER); else cs.setInt(9, e.getTecnicoId());
            filas = cs.executeUpdate();
        } catch (SQLException ex) {
            ex.printStackTrace();
            filas = 0;
        } finally {
            cerrarConexion();
        }
        return filas;
    }

    public int actualizarEquipo(Equipo e) {
        int filas = 0;
        try {
            abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_actualizarEquipo(?,?,?,?,?,?,?,?,?,?) }");
            cs.setInt(1, e.getIdEquipo());
            cs.setString(2, e.getCodInventario());
            cs.setString(3, e.getDescripcion());
            cs.setString(4, e.getMarca());
            cs.setString(5, e.getModelo());
            cs.setString(6, e.getSerie());
            cs.setString(7, e.getTipo());
            cs.setString(8, e.getUbicacion());
            cs.setString(9, e.getEstado());
            if (e.getTecnicoId() == null) cs.setNull(10, java.sql.Types.INTEGER); else cs.setInt(10, e.getTecnicoId());
            filas = cs.executeUpdate();
        } catch (SQLException ex) {
            ex.printStackTrace();
            filas = 0;
        } finally {
            cerrarConexion();
        }
        return filas;
    }

    public int eliminarEquipo(int id) {
        int filas = 0;
        try {
            abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_eliminarEquipo(?) }");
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

    // Trae tecnicos activos para el combo (usa la misma estructura Tecnico bean)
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
