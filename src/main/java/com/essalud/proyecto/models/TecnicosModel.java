package com.essalud.proyecto.models;

import java.sql.CallableStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.essalud.proyecto.beans.Tecnico;
import com.essalud.proyecto.utilitarios.Conexion;
import com.essalud.proyecto.dto.MantenimientosPorTecnicoDTO;

public class TecnicosModel extends Conexion {

    CallableStatement cs;
    ResultSet rs;

 // Agregar este import

    // Agregar este método en la clase TecnicosModel
    public List<MantenimientosPorTecnicoDTO> reporteMantenimientosPorTecnico() {
        List<MantenimientosPorTecnicoDTO> lista = new ArrayList<>();
        try {
            this.abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_reporteMantenimientosPorTecnico() }");
            rs = cs.executeQuery();
            while (rs.next()) {
                MantenimientosPorTecnicoDTO dto = new MantenimientosPorTecnicoDTO(
                    rs.getString("tecnico"),
                    rs.getString("codigo_tecnico"),
                    rs.getInt("total_mantenimientos"),
                    rs.getInt("preventivos"),
                    rs.getInt("correctivos"),
                    rs.getInt("pendientes"),
                    rs.getInt("completados")
                );
                lista.add(dto);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            this.cerrarConexion();
        }
        return lista;
    }
    
    
    // LISTAR TODOS LOS TÉCNICOS
    public List<Tecnico> listarTecnicos() {
        List<Tecnico> lista = new ArrayList<>();
        try {
            this.abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_listarTecnicos() }");
            rs = cs.executeQuery();
            while (rs.next()) {
                Tecnico t = new Tecnico();
                t.setIdTecnico(rs.getInt("idtecnico"));
                t.setCodigoTecnico(rs.getString("codigo_tecnico"));
                t.setDni(rs.getString("dni"));
                t.setNombrePila(rs.getString("nombre_pila"));
                t.setNombreCompleto(rs.getString("nombre_completo"));
                t.setEspecialidad(rs.getString("especialidad"));
                t.setTelefono(rs.getString("telefono"));
                t.setEmail(rs.getString("email"));
                t.setEstado(rs.getString("estado"));
                t.setFechaRegistro(rs.getTimestamp("fecha_registro"));
                lista.add(t);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            this.cerrarConexion();
        }
        return lista;
    }

    // INSERTAR TÉCNICO
    public int insertarTecnico(Tecnico t) {
        try {
            int filasAfectadas = 0;
            this.abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_insertarTecnico(?,?,?,?,?,?,?,?) }");
            cs.setString(1, t.getCodigoTecnico());
            cs.setString(2, t.getDni());
            cs.setString(3, t.getNombrePila());
            cs.setString(4, t.getNombreCompleto());
            cs.setString(5, t.getEspecialidad());
            cs.setString(6, t.getTelefono());
            cs.setString(7, t.getEmail());
            cs.setString(8, t.getEstado());
            filasAfectadas = cs.executeUpdate();
            return filasAfectadas;
        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        } finally {
            this.cerrarConexion();
        }
    }

    // OBTENER TÉCNICO POR ID
    public Tecnico obtenerTecnico(int id) {
        Tecnico t = new Tecnico();
        try {
            this.abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_obtenerTecnico(?) }");
            cs.setInt(1, id);
            rs = cs.executeQuery();
            if (rs.next()) {
                t.setIdTecnico(rs.getInt("idtecnico"));
                t.setCodigoTecnico(rs.getString("codigo_tecnico"));
                t.setDni(rs.getString("dni"));
                t.setNombrePila(rs.getString("nombre_pila"));
                t.setNombreCompleto(rs.getString("nombre_completo"));
                t.setEspecialidad(rs.getString("especialidad"));
                t.setTelefono(rs.getString("telefono"));
                t.setEmail(rs.getString("email"));
                t.setEstado(rs.getString("estado"));
                t.setFechaRegistro(rs.getTimestamp("fecha_registro"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        } finally {
            this.cerrarConexion();
        }
        return t;
    }

    // ACTUALIZAR TÉCNICO
    public int actualizarTecnico(Tecnico t) {
        try {
            int filasAfectadas = 0;
            this.abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_actualizarTecnico(?,?,?,?,?,?,?,?,?) }");
            cs.setInt(1, t.getIdTecnico());
            cs.setString(2, t.getCodigoTecnico());
            cs.setString(3, t.getDni());
            cs.setString(4, t.getNombrePila());
            cs.setString(5, t.getNombreCompleto());
            cs.setString(6, t.getEspecialidad());
            cs.setString(7, t.getTelefono());
            cs.setString(8, t.getEmail());
            cs.setString(9, t.getEstado());
            filasAfectadas = cs.executeUpdate();
            return filasAfectadas;
        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        } finally {
            this.cerrarConexion();
        }
    }

    // ELIMINAR TÉCNICO
    public int eliminarTecnico(int id) {
        try {
            int filasAfectadas = 0;
            this.abrirConexion();
            cs = conexion.prepareCall("{ CALL sp_eliminarTecnico(?) }");
            cs.setInt(1, id);
            filasAfectadas = cs.executeUpdate();
            return filasAfectadas;
        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        } finally {
            this.cerrarConexion();
        }
    }

}
