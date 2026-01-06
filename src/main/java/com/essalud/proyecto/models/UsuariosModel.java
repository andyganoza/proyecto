package com.essalud.proyecto.models;

import java.sql.CallableStatement;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.essalud.proyecto.beans.Usuario;
import com.essalud.proyecto.utilitarios.Conexion;

public class UsuariosModel extends Conexion {

    CallableStatement cs;
    ResultSet rs;

    /**
     * Autentica un usuario
     */
    public Usuario autenticarUsuario(String nombreUsuario, String password) {
        Usuario usuario = null;
        try {
            String sql = "CALL sp_autenticarUsuario(?,?)";
            this.abrirConexion();
            cs = conexion.prepareCall(sql);
            cs.setString(1, nombreUsuario);
            cs.setString(2, password);
            rs = cs.executeQuery();
            
            if (rs.next()) {
                usuario = new Usuario();
                usuario.setIdUsuario(rs.getInt("idusuario"));
                usuario.setNombreUsuario(rs.getString("nombre_usuario"));
                usuario.setNombreCompleto(rs.getString("nombre_completo"));
                usuario.setEmail(rs.getString("email"));
                usuario.setRol(rs.getString("rol"));
                usuario.setEstado(rs.getString("estado"));
            }
            
            this.cerrarConexion();
        } catch (SQLException e) {
            e.printStackTrace();
            this.cerrarConexion();
        }
        return usuario;
    }
    
    
    
    

    /**
     * Lista todos los usuarios
     */
    public List<Usuario> listarUsuarios() {
        List<Usuario> lista = new ArrayList<>();

        try {
            ArrayList<Usuario> usuarios = new ArrayList<>();
            String sql = "CALL sp_listarUsuarios()";
            this.abrirConexion();
            cs = conexion.prepareCall(sql);
            rs = cs.executeQuery();
            
            while (rs.next()) {
                Usuario usuario = new Usuario();
                usuario.setIdUsuario(rs.getInt("idusuario"));
                usuario.setNombreUsuario(rs.getString("nombre_usuario"));
                usuario.setNombreCompleto(rs.getString("nombre_completo"));
                usuario.setEmail(rs.getString("email"));
                usuario.setRol(rs.getString("rol"));
                usuario.setEstado(rs.getString("estado"));
                usuario.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                usuarios.add(usuario);
            }
            
            this.cerrarConexion();
            return usuarios;
        } catch (SQLException e) {
            e.printStackTrace();
            this.cerrarConexion();
            return null;
        }
    }

    /**
     * Inserta un nuevo usuario
     */
    public int insertarUsuario(Usuario usuario) {
        try {
            int filasAfectadas = 0;
            String sql = "CALL sp_insertarUsuario(?,?,?,?,?)";
            
            this.abrirConexion();
            cs = conexion.prepareCall(sql);
            cs.setString(1, usuario.getNombreUsuario());
            cs.setString(2, usuario.getPassword());
            cs.setString(3, usuario.getNombreCompleto());
            cs.setString(4, usuario.getEmail());
            cs.setString(5, usuario.getRol());
            filasAfectadas = cs.executeUpdate();
            this.cerrarConexion();
            return filasAfectadas;
            
        } catch (SQLException e) {
            e.printStackTrace();
            this.cerrarConexion();
            return 0;
        }
    }
    
    public List<Usuario> buscarUsuarios(String texto) {
        List<Usuario> lista = new ArrayList<>();

        try {
            abrirConexion();

            String sql = "SELECT * FROM usuarios " +
                         "WHERE nombre_usuario LIKE ? " +
                         "OR nombre_completo LIKE ? " +
                         "OR email LIKE ?";

            PreparedStatement ps = conexion.prepareStatement(sql);
            String filtro = "%" + texto + "%";

            ps.setString(1, filtro);
            ps.setString(2, filtro);
            ps.setString(3, filtro);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Usuario u = new Usuario();
                u.setIdUsuario(0);
                u.setNombreUsuario(filtro);
                u.setNombreCompleto(rs.getString("nombre_completo"));
                u.setEmail(rs.getString("email"));
                u.setRol(rs.getString("rol"));
                u.setEstado(rs.getString("estado"));
                lista.add(u);
            }

            cerrarConexion();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }


    /**
     * Obtiene un usuario por ID
     */
    public Usuario obtenerUsuario(int idUsuario) {
        Usuario usuario = null;

        try {
            String sql = "CALL sp_obtenerUsuario(?)";
            this.abrirConexion();

            cs = conexion.prepareCall(sql);
            cs.setInt(1, idUsuario);

            // 👇 EJECUCIÓN CORRECTA PARA SP
            cs.execute();
            rs = cs.getResultSet();

            if (rs != null && rs.next()) {
                usuario = new Usuario();
                usuario.setIdUsuario(rs.getInt("idusuario"));
                usuario.setNombreUsuario(rs.getString("nombre_usuario"));
                usuario.setNombreCompleto(rs.getString("nombre_completo"));
                usuario.setEmail(rs.getString("email"));
                usuario.setRol(rs.getString("rol"));
                usuario.setEstado(rs.getString("estado"));
                usuario.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
            } else {
                System.out.println(">>> NO SE ENCONTRO USUARIO ID=" + idUsuario);
            }

        } catch (Exception e) {
            System.out.println(">>> ERROR obtenerUsuario ID=" + idUsuario);
            e.printStackTrace();
        } finally {
            this.cerrarConexion();
        }

        return usuario;
    }

    /**
     * Modifica un usuario
     */
    public int modificarUsuario(Usuario usuario) {
        try {
            int filasAfectadas = 0;
            String sql = "CALL sp_modificarUsuario(?,?,?,?,?,?)";
            this.abrirConexion();
            cs = conexion.prepareCall(sql);
            cs.setInt(1, usuario.getIdUsuario());
            cs.setString(2, usuario.getNombreUsuario());
            cs.setString(3, usuario.getNombreCompleto());
            cs.setString(4, usuario.getEmail());
            cs.setString(5, usuario.getRol());
            cs.setString(6, usuario.getEstado());
            filasAfectadas = cs.executeUpdate();
            
            this.cerrarConexion();
            return filasAfectadas;
            
        } catch (SQLException e) {
            e.printStackTrace();
            this.cerrarConexion();
            return 0;
        }
    }

    /**
     * Cambia la contraseña de un usuario
     */
    public int cambiarPassword(int idUsuario, String passwordNueva) {
        try {
            int filasAfectadas = 0;
            String sql = "CALL sp_cambiarPassword(?,?)";
            this.abrirConexion();
            cs = conexion.prepareCall(sql);
            cs.setInt(1, idUsuario);
            cs.setString(2, passwordNueva);
            filasAfectadas = cs.executeUpdate();
            
            this.cerrarConexion();
            return filasAfectadas;
            
        } catch (SQLException e) {
            e.printStackTrace();
            this.cerrarConexion();
            return 0;
        }
    }

    /**
     * Elimina un usuario
     */
    public int eliminarUsuario(int idUsuario) {
        try {
            int filasAfectadas = 0;
            String sql = "CALL sp_eliminarUsuario(?)";
            this.abrirConexion();
            cs = conexion.prepareCall(sql);
            cs.setInt(1, idUsuario);
            filasAfectadas = cs.executeUpdate();
            
            this.cerrarConexion();
            return filasAfectadas;
            
        } catch (SQLException e) {
            e.printStackTrace();
            this.cerrarConexion();
            return 0;
        }
    }
}