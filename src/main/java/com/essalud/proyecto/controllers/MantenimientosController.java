package com.essalud.proyecto.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.essalud.proyecto.beans.Mantenimiento;
import com.essalud.proyecto.models.MantenimientosModel;
import com.essalud.proyecto.beans.Tecnico;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet("/MantenimientosController")
@MultipartConfig
public class MantenimientosController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private MantenimientosModel model = new MantenimientosModel();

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
        List<Mantenimiento> lista = model.listarMantenimientos();
        request.setAttribute("listaMantenimientos", lista);

        long total = lista.size();
        long pendientes = lista.stream()
                .filter(m -> "PENDIENTE".equalsIgnoreCase(m.getEstado()))
                .count();
        long enAtencion = lista.stream()
                .filter(m -> "EN ATENCION".equalsIgnoreCase(m.getEstado()))
                .count();
        long finalizados = lista.stream()
                .filter(m -> "FINALIZADO".equalsIgnoreCase(m.getEstado()))
                .count();
        long software = lista.stream()
                .filter(m -> "SOFTWARE".equalsIgnoreCase(m.getTipoIncidencia()))
                .count();
        long hardware = lista.stream()
                .filter(m -> "HARDWARE".equalsIgnoreCase(m.getTipoIncidencia()))
                .count();

        request.setAttribute("totalMantenimientos", total);
        request.setAttribute("totalPendientes", pendientes);
        request.setAttribute("totalEnAtencion", enAtencion);
        request.setAttribute("totalFinalizados", finalizados);
        request.setAttribute("totalSoftware", software);
        request.setAttribute("totalHardware", hardware);

        request.getRequestDispatcher("/mantenimientos/listaMantenimientos.jsp")
                .forward(request, response);

    } catch (Exception ex) {
        Logger.getLogger(MantenimientosController.class.getName())
                .log(Level.SEVERE, "Error al listar mantenimientos", ex);
    }
}

    // ============================================================
    // NORMALIZACIÓN
    // ============================================================
    private String normalizar(String txt) {
        if (txt == null)
            return "";
        return txt.toUpperCase().trim()
                .replaceAll("\\s+", " ")
                .replace("Á", "A")
                .replace("É", "E")
                .replace("Í", "I")
                .replace("Ó", "O")
                .replace("Ú", "U");
    }

    // ============================================================
    // ENTEROS SEGUROS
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
        request.setAttribute("mantenimiento", new Mantenimiento());
        
        request.getRequestDispatcher("/mantenimientos/fragments/formNuevo.jsp")
                .forward(request, response);
    } catch (Exception ex) {
        Logger.getLogger(MantenimientosController.class.getName())
                .log(Level.SEVERE, "Error al cargar formulario nuevo", ex);
    }
}

// ============================================================
// FORM EDITAR
// ============================================================
private void cargarFormularioEditar(HttpServletRequest request, HttpServletResponse response) {
    try {
        int id = Integer.parseInt(request.getParameter("id"));
        Mantenimiento m = model.obtenerMantenimiento(id);
        List<Tecnico> tecnicos = model.listarTecnicosActivos();

        request.setAttribute("tecnicosActivos", tecnicos);
        request.setAttribute("mantenimiento", m);
        
        request.getRequestDispatcher("/mantenimientos/fragments/formEditar.jsp")
                .forward(request, response);
    } catch (Exception ex) {
        Logger.getLogger(MantenimientosController.class.getName())
                .log(Level.SEVERE, "Error al cargar formulario editar", ex);
    }
}
// ============================================================
// INSERTAR
// ============================================================
private void insertar(HttpServletRequest request, HttpServletResponse response, boolean esAjax) {
    try {
        Mantenimiento m = new Mantenimiento();
        m.setTipoIncidencia(normalizar(request.getParameter("tipoIncidencia")));
        m.setDescripcion(normalizar(request.getParameter("descripcion")));
        m.setUbicacion(normalizar(request.getParameter("ubicacion")));
        m.setEstado("PENDIENTE"); // Estado inicial por defecto
        m.setTecnicoId(getInt(request, "tecnicoId"));

        boolean ok = model.insertarMantenimiento(m) > 0;

        if (esAjax) {
            enviarJSON(response, ok, ok ? "Incidencia registrada correctamente"
                    : "Error al registrar incidencia");
            return;
        }

        setMensaje(request, ok ? "Incidencia registrada correctamente"
                : "Error al registrar incidencia");
        listar(request, response);

    } catch (Exception ex) {
        Logger.getLogger(MantenimientosController.class.getName())
                .log(Level.SEVERE, "Error al insertar mantenimiento", ex);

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
        Mantenimiento m = new Mantenimiento();
        m.setIdMantenimiento(Integer.parseInt(request.getParameter("id")));
        m.setTipoIncidencia(normalizar(request.getParameter("tipoIncidencia")));
        m.setDescripcion(normalizar(request.getParameter("descripcion")));
        m.setUbicacion(normalizar(request.getParameter("ubicacion")));
        m.setEstado(normalizar(request.getParameter("estado")));
        m.setTecnicoId(getInt(request, "tecnicoId"));

        boolean ok = model.actualizarMantenimiento(m) > 0;

        if (esAjax) {
            enviarJSON(response, ok, ok ? "Incidencia actualizada correctamente"
                    : "Error al actualizar incidencia");
            return;
        }

        setMensaje(request, ok ? "Incidencia actualizada correctamente"
                : "Error al actualizar incidencia");
        listar(request, response);

    } catch (Exception ex) {
        Logger.getLogger(MantenimientosController.class.getName())
                .log(Level.SEVERE, "Error al modificar mantenimiento", ex);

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
            boolean ok = model.eliminarMantenimiento(id) > 0;

            setMensaje(request, ok ? "Incidencia eliminada correctamente"
                    : "Error al eliminar incidencia");

        } catch (Exception ex) {
            Logger.getLogger(MantenimientosController.class.getName())
                    .log(Level.SEVERE, null, ex);
            setMensaje(request, "Error: " + ex.getMessage());
        }
        listar(request, response);
    }

    // ============================================================
    // MENSAJES
    // ============================================================
    private void setMensaje(HttpServletRequest req, String msg) {
        req.getSession().setAttribute("mensaje", msg);
    }

    // ============================================================
    // JSON AJAX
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
    // GET / POST
    // ============================================================
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        processRequest(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        processRequest(req, resp);
    }
}
