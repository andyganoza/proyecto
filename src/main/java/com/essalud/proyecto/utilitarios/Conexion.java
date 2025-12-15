package com.essalud.proyecto.utilitarios;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    protected Connection conexion;

    private final String URL = "jdbc:mysql://localhost:3306/bd_mantenimientos";
    private final String USUARIO = "root";
    private final String CLAVE = "123456"; // ⚠️ cambia tu contraseña real

    // Abre la conexión a la base de datos
    protected void abrirConexion() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conexion = DriverManager.getConnection(URL, USUARIO, CLAVE);
            System.out.println("✅ Conexión establecida con la base de datos.");
        } catch (ClassNotFoundException e) {
            System.err.println("❌ No se encontró el driver JDBC de MySQL.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("❌ Error al conectar con la base de datos.");
            e.printStackTrace();
        }
    }

    // Cierra la conexión
    protected void cerrarConexion() {
        try {
            if (conexion != null && !conexion.isClosed()) {
                conexion.close();
                System.out.println("🔒 Conexión cerrada correctamente.");
            }
        } catch (SQLException e) {
            System.err.println("⚠️ Error al cerrar la conexión.");
            e.printStackTrace();
        }
    }
}
