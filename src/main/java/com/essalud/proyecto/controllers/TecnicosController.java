package com.essalud.proyecto.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.essalud.proyecto.beans.Tecnico;
import com.essalud.proyecto.dto.MantenimientosPorTecnicoDTO;
import com.essalud.proyecto.models.TecnicosModel;
import com.essalud.proyecto.utilitarios.UtilsJson;

@WebServlet("/TecnicosController")
@MultipartConfig
public class TecnicosController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private TecnicosModel model = new TecnicosModel();

    public TecnicosController() {
        super();
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String op = request.getParameter("op");
        if (op == null) op = "listar";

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
            case "insertarAjax":
            case "insertar":
                insertar(request, response, esAjax);
                break;
            case "modificarAjax":
            case "modificar":
                modificar(request, response, esAjax);
                break;
            case "reporteMantenimientos":
                reporteMantenimientos(request, response);
                break;
            case "eliminar":
                eliminar(request, response);
                break;
            default:
                listar(request, response);
                break;
        }
    }

    /* ================= LISTAR ================= */
    private void listar(HttpServletRequest request, HttpServletResponse response) {
        try {
            List<Tecnico> lista = model.listarTecnicos();

            long total = lista.size();
            long activos = lista.stream().filter(t -> "ACTIVO".equals(t.getEstado())).count();
            long capacitacion = lista.stream().filter(t -> "EN CAPACITACION".equals(t.getEstado())).count();
            long inactivos = lista.stream().filter(t -> "INACTIVO".equals(t.getEstado())).count();

            request.setAttribute("listaTecnicos", lista);
            request.setAttribute("totalTecnicos", total);
            request.setAttribute("totalActivos", activos);
            request.setAttribute("totalCapacitacion", capacitacion);
            request.setAttribute("totalInactivos", inactivos);

            request.getRequestDispatcher("/tecnicos/listaTecnicos.jsp").forward(request, response);
        } catch (ServletException | IOException e) {
            Logger.getLogger(TecnicosController.class.getName()).log(Level.SEVERE, null, e);
        }
    }

    /* ================= REPORTE MANTENIMIENTOS POR TÉCNICO ================= */
    private void reporteMantenimientos(HttpServletRequest request, HttpServletResponse response) {
        try {
            System.out.println("=== INICIO reporteMantenimientos ===");
            
            List<MantenimientosPorTecnicoDTO> lista = model.reporteMantenimientosPorTecnico();
            System.out.println("Lista obtenida, tamaño: " + (lista != null ? lista.size() : "NULL"));
            
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            
            StringBuilder json = new StringBuilder("[");
            if (lista != null) {
                for (int i = 0; i < lista.size(); i++) {
                    MantenimientosPorTecnicoDTO dto = lista.get(i);
                    if (i > 0) json.append(",");
                    json.append("{");
                    json.append("\"tecnico\":\"").append(dto.getTecnico() != null ? dto.getTecnico() : "Sin asignar").append("\",");
                    json.append("\"codigoTecnico\":\"").append(dto.getCodigoTecnico() != null ? dto.getCodigoTecnico() : "-").append("\",");
                    json.append("\"totalMantenimientos\":").append(dto.getTotalMantenimientos()).append(",");
                    json.append("\"preventivos\":").append(dto.getPreventivos()).append(",");
                    json.append("\"correctivos\":").append(dto.getCorrectivos()).append(",");
                    json.append("\"pendientes\":").append(dto.getPendientes()).append(",");
                    json.append("\"completados\":").append(dto.getCompletados());
                    json.append("}");
                }
            }
            json.append("]");
            
            System.out.println("JSON generado: " + json.toString());
            
            PrintWriter out = response.getWriter();
            out.write(json.toString());
            out.flush();
            
            System.out.println("=== FIN reporteMantenimientos OK ===");
            
        } catch (Exception e) {
            System.out.println("=== ERROR en reporteMantenimientos ===");
            e.printStackTrace();
            try {
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("[]");
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }

    /* ================= FORMULARIOS ================= */
    private void cargarFormularioNuevo(HttpServletRequest request, HttpServletResponse response) {
        try {
            request.setAttribute("tecnico", new Tecnico());
            request.getRequestDispatcher("/tecnicos/fragments/formNuevo.jsp").forward(request, response);
        } catch (ServletException | IOException e) {
            Logger.getLogger(TecnicosController.class.getName()).log(Level.SEVERE, null, e);
        }
    }

    private void cargarFormularioEditar(HttpServletRequest request, HttpServletResponse response) {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Tecnico t = model.listarTecnicos().stream()
                    .filter(x -> x.getIdTecnico() == id)
                    .findFirst()
                    .orElse(null);

            request.setAttribute("tecnico", t);
            request.getRequestDispatcher("/tecnicos/fragments/formNuevo.jsp").forward(request, response);
        } catch (ServletException | IOException e) {
            Logger.getLogger(TecnicosController.class.getName()).log(Level.SEVERE, null, e);
        }
    }

    /* ================= INSERTAR ================= */
    private void insertar(HttpServletRequest request, HttpServletResponse response, boolean esAjax) {
        try {
            Tecnico t = new Tecnico();
            t.setCodigoTecnico(request.getParameter("codigo"));
            t.setDni(request.getParameter("dni"));
            t.setNombrePila(request.getParameter("nombrePila"));
            t.setNombreCompleto(request.getParameter("nombreCompleto"));
            t.setEspecialidad(request.getParameter("especialidad"));
            t.setTelefono(request.getParameter("telefono"));
            t.setEmail(request.getParameter("email"));
            t.setEstado(request.getParameter("estado"));

            int resultado = model.insertarTecnico(t);
            boolean ok = resultado > 0;

            if (esAjax) {
                enviarJSON(response, ok, ok ? "Técnico registrado correctamente" : "Error al registrar técnico");
            } else {
                request.getSession().setAttribute("mensaje", ok ? "Registro exitoso" : "Registro fallido");
                listar(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            if (esAjax) {
                enviarJSON(response, false, "Error: " + e.getMessage());
            } else {
                try {
                    request.getSession().setAttribute("mensaje", "Error: " + e.getMessage());
                    listar(request, response);
                } catch (Exception ex) {
                    ex.printStackTrace();
                }
            }
        }
    }

    /* ================= MODIFICAR ================= */
    private void modificar(HttpServletRequest request, HttpServletResponse response, boolean esAjax) {
        try {
            Tecnico t = new Tecnico();
            t.setIdTecnico(Integer.parseInt(request.getParameter("id")));
            t.setCodigoTecnico(request.getParameter("codigo"));
            t.setDni(request.getParameter("dni"));
            t.setNombrePila(request.getParameter("nombrePila"));
            t.setNombreCompleto(request.getParameter("nombreCompleto"));
            t.setEspecialidad(request.getParameter("especialidad"));
            t.setTelefono(request.getParameter("telefono"));
            t.setEmail(request.getParameter("email"));
            t.setEstado(request.getParameter("estado"));

            int resultado = model.actualizarTecnico(t);
            boolean ok = resultado > 0;

            if (esAjax) {
                enviarJSON(response, ok, ok ? "Técnico actualizado correctamente" : "Error al actualizar técnico");
            } else {
                request.getSession().setAttribute("mensaje", ok ? "Modificación exitosa" : "Modificación fallida");
                listar(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            if (esAjax) {
                enviarJSON(response, false, "Error: " + e.getMessage());
            } else {
                try {
                    request.getSession().setAttribute("mensaje", "Error: " + e.getMessage());
                    listar(request, response);
                } catch (Exception ex) {
                    ex.printStackTrace();
                }
            }
        }
    }

    /* ================= ELIMINAR ================= */
    private void eliminar(HttpServletRequest request, HttpServletResponse response) {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            int resultado = model.eliminarTecnico(id);
            boolean ok = resultado > 0;

            request.getSession().setAttribute("mensaje",
                    ok ? "Técnico eliminado correctamente" : "Error al eliminar técnico");

        } catch (Exception e) {
            Logger.getLogger(TecnicosController.class.getName()).log(Level.SEVERE, null, e);
            request.getSession().setAttribute("mensaje", "Error: " + e.getMessage());
        }
        listar(request, response);
    }



    /* ================= JSON UTILS ================= */
    private void enviarJSON(HttpServletResponse response, boolean success, String mensaje) {
        try {
            response.reset();
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.setHeader("Cache-Control", "no-cache");

            String json = "{\"success\":" + success + ",\"mensaje\":\"" +
                    mensaje.replace("\"", "'").replace("\n", " ").replace("\r", " ") + "\"}";

            try (PrintWriter out = response.getWriter()) {
                out.write(json);
                out.flush();
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    /* ================= OVERRIDES ================= */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
