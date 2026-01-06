package com.essalud.proyecto.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.essalud.proyecto.beans.Equipo;
import com.essalud.proyecto.beans.Tecnico;
import com.essalud.proyecto.models.EquiposModel;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet("/EquiposController")
@MultipartConfig
public class EquiposController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private EquiposModel model = new EquiposModel();

    // ============================================================
    // MÉTODO CENTRAL
    // ============================================================
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String op = request.getParameter("op");
        if (op == null)
            op = "listar";

        boolean esAjax = op.endsWith("Ajax");

        switch (op) {
            case "listar":
                listar(request, response);
                break;

            case "nuevo":
                cargarFormularioNuevo(request, response);
                break;

            case "editar":
                cargarFormularioEditar(request, response);
                break;

            case "insertar":
            case "insertarAjax":
                insertar(request, response, esAjax);
                break;

            case "modificar":
            case "modificarAjax":
                modificar(request, response, esAjax);
                break;

            case "eliminar":
                eliminar(request, response);
                break;

            default:
                listar(request, response);
                break;
        }
    }

    // ============================================================
    // LISTAR
    // ============================================================
    private void listar(HttpServletRequest request, HttpServletResponse response) {
        try {
            List<Equipo> lista = model.listarEquipos();
            request.setAttribute("listaEquipos", lista);

            long total = lista.size();
            long operativos = lista.stream().filter(e -> "OPERATIVO".equalsIgnoreCase(e.getEstado())).count();
            long enReparacion = lista.stream().filter(e -> "EN REPARACION".equalsIgnoreCase(e.getEstado())).count();
            long inoperativos = lista.stream().filter(e -> "INOPERATIVO".equalsIgnoreCase(e.getEstado())).count();

            request.setAttribute("totalEquipos", total);
            request.setAttribute("totalOperativos", operativos);
            request.setAttribute("totalEnReparacion", enReparacion);
            request.setAttribute("totalInoperativos", inoperativos);
            System.out.println("===== DEBUG LISTAR =====");
            System.out.println("totalEquipos = " + total);
            System.out.println("totalOperativos = " + operativos);
            System.out.println("totalEnReparacion = " + enReparacion);
            System.out.println("totalInoperativos = " + inoperativos);
            System.out.println("========================");

            request.getRequestDispatcher("/equipos/listaEquipos.jsp").forward(request, response);

        } catch (Exception ex) {
            Logger.getLogger(EquiposController.class.getName()).log(Level.SEVERE, "Error al listar equipos", ex);
        }
    }

    // ============================================================
    // NORMALIZACIÓN DE TEXTO
    // ============================================================
    private String normalizar(String txt) {
        if (txt == null)
            return "";
        return txt.toUpperCase().trim()
                .replaceAll("\\s+", " ")
                .replace("Ó", "O")
                .replace("Á", "A")
                .replace("É", "E")
                .replace("Í", "I")
                .replace("Ú", "U");
    }

    // ============================================================
    // OBTENER ENTEROS SEGUROS
    // ============================================================
    private Integer getInt(HttpServletRequest req, String param) {
        try {
            String val = req.getParameter(param);
            if (val == null || val.isEmpty())
                return null;
            return Integer.parseInt(val);
        } catch (Exception e) {
            return null;
        }
    }

    // ============================================================
    // FORM NUEVO
    // ============================================================
    private void cargarFormularioNuevo(HttpServletRequest request, HttpServletResponse response) {
        try {
            List<Tecnico> tecnicos = model.listarTecnicosActivos();

            request.setAttribute("tecnicosActivos", tecnicos);
            request.setAttribute("equipo", new Equipo());

            // RUTA CORREGIDA
            request.getRequestDispatcher("/equipos/fragments/formNuevo.jsp").forward(request, response);

        } catch (Exception ex) {
            Logger.getLogger(EquiposController.class.getName()).log(Level.SEVERE,
                    "Error al cargar formulario nuevo", ex);
        }
    }

    // ============================================================
    // FORM EDITAR
    // ============================================================
    private void cargarFormularioEditar(HttpServletRequest request, HttpServletResponse response) {
        try {
            int id = Integer.parseInt(request.getParameter("id"));

            Equipo e = model.obtenerEquipo(id);
            List<Tecnico> tecnicos = model.listarTecnicosActivos();

            request.setAttribute("tecnicosActivos", tecnicos);
            request.setAttribute("equipo", e);

            // RUTA CORREGIDA
            request.getRequestDispatcher("/equipos/fragments/formEditar.jsp").forward(request, response);

        } catch (Exception ex) {
            Logger.getLogger(EquiposController.class.getName()).log(Level.SEVERE,
                    "Error al cargar formulario de edición", ex);
        }
    }

    // ============================================================
    // INSERTAR
    // ============================================================
    private void insertar(HttpServletRequest request, HttpServletResponse response, boolean esAjax) {
        try {
            Equipo e = new Equipo();
            e.setCodInventario(normalizar(request.getParameter("codInventario")));
            e.setDescripcion(normalizar(request.getParameter("descripcion")));
            e.setMarca(normalizar(request.getParameter("marca")));
            e.setModelo(normalizar(request.getParameter("modelo")));
            e.setSerie(normalizar(request.getParameter("serie")));
            e.setTipo(normalizar(request.getParameter("tipo")));
            e.setUbicacion(normalizar(request.getParameter("ubicacion")));
            e.setEstado(normalizar(request.getParameter("estado")));
            e.setTecnicoId(getInt(request, "tecnicoId"));

            boolean ok = model.insertarEquipo(e) > 0;

            if (esAjax) {
                enviarJSON(response, ok, ok ? "Equipo registrado correctamente" : "Error al registrar equipo");
                return;
            }

            setMensaje(request, ok ? "Equipo registrado correctamente" : "Error al registrar equipo");
            listar(request, response);

        } catch (Exception ex) {
            Logger.getLogger(EquiposController.class.getName()).log(Level.SEVERE, "Error al insertar equipo", ex);

            if (esAjax)
                enviarJSON(response, false, "Error: " + ex.getMessage());
            else {
                setMensaje(request, "Error: " + ex.getMessage());
                listar(request, response);
            }
        }
    }

    // ============================================================
    // MODIFICAR
    // ============================================================
    private void modificar(HttpServletRequest request, HttpServletResponse response, boolean esAjax) {
        try {
            Equipo e = new Equipo();
            e.setIdEquipo(getInt(request, "id"));
            e.setCodInventario(normalizar(request.getParameter("codInventario")));
            e.setDescripcion(normalizar(request.getParameter("descripcion")));
            e.setMarca(normalizar(request.getParameter("marca")));
            e.setModelo(normalizar(request.getParameter("modelo")));
            e.setSerie(normalizar(request.getParameter("serie")));
            e.setTipo(normalizar(request.getParameter("tipo")));
            e.setUbicacion(normalizar(request.getParameter("ubicacion")));
            e.setEstado(normalizar(request.getParameter("estado")));
            e.setTecnicoId(getInt(request, "tecnicoId"));

            boolean ok = model.actualizarEquipo(e) > 0;

            if (esAjax) {
                enviarJSON(response, ok, ok ? "Equipo actualizado correctamente" : "Error al actualizar equipo");
                return;
            }

            setMensaje(request, ok ? "Equipo actualizado correctamente" : "Error al actualizar equipo");
            listar(request, response);

        } catch (Exception ex) {
            Logger.getLogger(EquiposController.class.getName()).log(Level.SEVERE,
                    "Error al modificar equipo", ex);

            if (esAjax)
                enviarJSON(response, false, "Error: " + ex.getMessage());
            else {
                setMensaje(request, "Error: " + ex.getMessage());
                listar(request, response);
            }
        }
    }

    // ============================================================
    // ELIMINAR
    // ============================================================
    private void eliminar(HttpServletRequest request, HttpServletResponse response) {
        try {
            int id = Integer.parseInt(request.getParameter("id"));

            boolean ok = model.eliminarEquipo(id) > 0;

            setMensaje(request, ok ? "Equipo eliminado correctamente" : "Error al eliminar equipo");

        } catch (Exception e) {
            Logger.getLogger(TecnicosController.class.getName()).log(Level.SEVERE, null, e);
            request.getSession().setAttribute("mensaje", "Error: " + e.getMessage());
        }
        listar(request, response);
    }

    // ============================================================
    // MENSAJES EN SESIÓN
    // ============================================================
    private void setMensaje(HttpServletRequest req, String msg) {
        req.getSession().setAttribute("mensaje", msg);
    }

    // ============================================================
    // RESPUESTA JSON AJAX
    // ============================================================
    private void enviarJSON(HttpServletResponse response, boolean success, String mensaje) {
        try {
            response.reset();
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.setHeader("Cache-Control", "no-cache");

            String json = "{\"success\":" + success + ",\"mensaje\":\""
                    + mensaje.replace("\"", "'").replace("\n", " ").replace("\r", " ") + "\"}";

            try (PrintWriter out = response.getWriter()) {
                out.write(json);
            }
        } catch (IOException ex) {
            ex.printStackTrace();
        }
    }

    // ============================================================
    // MÉTODOS GET/POST
    // ============================================================
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        processRequest(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        processRequest(req, resp);
    }
}
