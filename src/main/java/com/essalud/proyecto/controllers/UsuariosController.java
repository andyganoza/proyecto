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

import com.essalud.proyecto.beans.Equipo;
import com.essalud.proyecto.beans.Usuario;
import com.essalud.proyecto.models.UsuariosModel;

@WebServlet("/UsuariosController")
@MultipartConfig
public class UsuariosController extends HttpServlet {
private static final long serialVersionUID = 1L;

private UsuariosModel model = new UsuariosModel();


public UsuariosController() { super(); }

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

    case "insertar":
    case "insertarAjax":
        insertar(request, response, esAjax);
        break;

        case "totalesAjax": totalesAjax(request, response); break;
        case "cambiarPassword": cargarFormularioPassword(request, response); break;
        case "cambiarPasswordAjax": cambiarPassword(request, response); break;

        case "buscar":
            buscar(request, response);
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

/* ================= LISTAR ================= */
private void listar(HttpServletRequest request, HttpServletResponse response) {
    try {
        String usuario = request.getParameter("usuario");
        String nombreCompleto = request.getParameter("nombreCompleto");
        String email = request.getParameter("email");

        List<Usuario> lista = model.listarUsuarios();

        // FILTRO
        if (usuario != null && !usuario.trim().isEmpty()) {
            lista.removeIf(u -> !u.getNombreUsuario().toLowerCase()
                    .contains(usuario.toLowerCase()));
        }

        if (nombreCompleto != null && !nombreCompleto.trim().isEmpty()) {
            lista.removeIf(u -> !u.getNombreCompleto().toLowerCase()
                    .contains(nombreCompleto.toLowerCase()));
        }

        if (email != null && !email.trim().isEmpty()) {
            lista.removeIf(u -> !u.getEmail().toLowerCase()
                    .contains(email.toLowerCase()));
        }

        long total = lista.size();
        long admins = lista.stream().filter(u -> "ADMIN".equalsIgnoreCase(u.getRol())).count();
        long usuariosRol = lista.stream().filter(u -> "USUARIO".equalsIgnoreCase(u.getRol())).count();

        request.setAttribute("listaUsuarios", lista);
        request.setAttribute("totalUsuarios", total);
        request.setAttribute("totalAdmins", admins);
        request.setAttribute("totalUsuariosRol", usuariosRol);

        request.getRequestDispatcher("/usuarios/listaUsuarios.jsp").forward(request, response);

    } catch (Exception e) {
        e.printStackTrace();
    }
}





private void totalesAjax(HttpServletRequest request, HttpServletResponse response) {
    try {
        List<Usuario> lista = model.listarUsuarios();
        int totalUsuarios = 0;
        int totalAdmins = 0;
        int totalUsuariosRol = 0;

        if(lista != null) {
            for (Usuario u : lista) {
                if (!"ACTIVO".equalsIgnoreCase(u.getEstado())) continue;
                totalUsuarios++;
                if ("ADMIN".equalsIgnoreCase(u.getRol())) totalAdmins++;
                else totalUsuariosRol++;
            }
        }

        String json = "{"
                + "\"totalUsuarios\":" + totalUsuarios + ","
                + "\"totalAdmins\":" + totalAdmins + ","
                + "\"totalUsuariosRol\":" + totalUsuariosRol
                + "}";
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(json);

    } catch (Exception e) {
        e.printStackTrace();
        try { response.getWriter().write("{\"totalUsuarios\":0,\"totalAdmins\":0,\"totalUsuariosRol\":0}"); }
        catch(Exception ex) {}
    }
}

/* ================= FORMULARIOS ================= */
private void cargarFormularioNuevo(HttpServletRequest request, HttpServletResponse response) {
    try {
        request.setAttribute("usuario", new Usuario());
        request.getRequestDispatcher("/usuarios/fragments/formNuevo.jsp").forward(request, response);
    } catch (Exception e) {
        Logger.getLogger(UsuariosController.class.getName()).log(Level.SEVERE, null, e);
    }
}

private void cargarFormularioEditar(HttpServletRequest request, HttpServletResponse response) {
    try {
        int id = Integer.parseInt(request.getParameter("id"));

        Usuario u = model.obtenerUsuario(id);

        request.setAttribute("usuario", u);

        request.getRequestDispatcher("/usuarios/fragments/formEditar.jsp")
               .forward(request, response);

    } catch (Exception e) {
        Logger.getLogger(UsuariosController.class.getName())
              .log(Level.SEVERE, "Error al cargar formulario editar usuario", e);
    }
}


private void cargarFormularioPassword(HttpServletRequest request, HttpServletResponse response) {
    try {
        int id = Integer.parseInt(request.getParameter("id"));
        Usuario usuario = model.obtenerUsuario(id);
        request.setAttribute("usuario", usuario);
        request.getRequestDispatcher("/usuarios/fragments/formPassword.jsp").forward(request, response);
    } catch (Exception e) {
        Logger.getLogger(UsuariosController.class.getName()).log(Level.SEVERE, null, e);
    }
}

/* ================= INSERTAR ================= */
private void insertar(HttpServletRequest request, HttpServletResponse response, boolean esAjax) {
    try {
        Usuario u = new Usuario();
        u.setNombreUsuario(request.getParameter("nombreUsuario"));
        u.setPassword(request.getParameter("password"));
        u.setNombreCompleto(request.getParameter("nombreCompleto"));
        u.setEmail(request.getParameter("email"));
        u.setRol(request.getParameter("rol"));
        u.setEstado("ACTIVO");

        int resultado = model.insertarUsuario(u);
        boolean ok = resultado > 0;

        if (esAjax) {
            enviarJSON(response, ok, ok ? "Usuario registrado correctamente" : "Error al registrar usuario");
        } else {
            request.getSession().setAttribute("mensaje", ok ? "Registro exitoso" : "Registro fallido");
            listar(request, response);
        }
    } catch (Exception e) {
        if (esAjax) enviarJSON(response, false, "Error: " + e.getMessage());
        else {
            request.getSession().setAttribute("mensaje", "Error: " + e.getMessage());
            listar(request, response);
        }
    }
}


/* ================= MODIFICAR ================= */
private void modificar(HttpServletRequest request, HttpServletResponse response, boolean esAjax) {
    try {
        Usuario u = new Usuario();
        u.setIdUsuario(Integer.parseInt(request.getParameter("id")));
        u.setNombreUsuario(request.getParameter("nombreUsuario"));
        u.setNombreCompleto(request.getParameter("nombreCompleto"));
        u.setEmail(request.getParameter("email"));
        u.setRol(request.getParameter("rol"));
        u.setEstado(request.getParameter("estado"));

        int resultado = model.modificarUsuario(u);
        boolean ok = resultado > 0;

        if (esAjax) {
            enviarJSON(response, ok, ok ? "Usuario modificado correctamente" : "Error al modificar usuario");
        } else {
            request.getSession().setAttribute("mensaje", ok ? "Modificación exitosa" : "Modificación fallida");
            listar(request, response);
        }
    } catch (Exception e) {
        if (esAjax) enviarJSON(response, false, "Error: " + e.getMessage());
        else {
            request.getSession().setAttribute("mensaje", "Error: " + e.getMessage());
            listar(request, response);
        }
    }
}

/* ================= CAMBIAR PASSWORD ================= */
private void cambiarPassword(HttpServletRequest request, HttpServletResponse response) {
    try {
        int id = Integer.parseInt(request.getParameter("id"));
        String pass = request.getParameter("passwordNueva");
        int resultado = model.cambiarPassword(id, pass);
        enviarJSON(response, resultado > 0,
                resultado > 0 ? "Contraseña actualizada correctamente" : "Error al actualizar contraseña");
    } catch (Exception e) {
        enviarJSON(response, false, "Error: " + e.getMessage());
    }
}


private void buscar(HttpServletRequest request, HttpServletResponse response) {
    try {
        String texto = request.getParameter("texto");

        List<Usuario> lista = model.buscarUsuarios(texto);

        // calcular totales en base a la lista filtrada
        long total = lista.size();
        long admins = lista.stream().filter(u -> "ADMIN".equalsIgnoreCase(u.getRol())).count();
        long usuarios = lista.stream().filter(u -> "USUARIO".equalsIgnoreCase(u.getRol())).count();

        request.setAttribute("listaUsuarios", lista);
        request.setAttribute("totalUsuarios", total);
        request.setAttribute("totalAdmins", admins);
        request.setAttribute("totalUsuariosRol", usuarios);
        request.setAttribute("textoBuscado", texto);

        request.getRequestDispatcher("/usuarios/listaUsuarios.jsp")
               .forward(request, response);

    } catch (Exception e) {
        e.printStackTrace();
    }
}



/* ================= ELIMINAR ================= */
private void eliminar(HttpServletRequest request, HttpServletResponse response) {
    try {
        int id = Integer.parseInt(request.getParameter("id"));
        int resultado = model.eliminarUsuario(id);
        boolean ok = resultado > 0;

        request.getSession().setAttribute("mensaje",
                ok ? "Usuario eliminado correctamente" : "Error al eliminar usuario");

    } catch (Exception e) {
        request.getSession().setAttribute("mensaje", "Error: " + e.getMessage());
    }
    listar(request, response);
}

/* ================= JSON ================= */
private void enviarJSON(HttpServletResponse response, boolean success, String mensaje) {
    try {
        response.reset();
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.setHeader("Cache-Control", "no-cache");

        String json = "{\"success\":" + success + ",\"mensaje\":\"" +
                mensaje.replace("\"", "'") + "\"}";

        PrintWriter out = response.getWriter();
        out.write(json);
        out.flush();
    } catch (IOException e) {
        e.printStackTrace();
    }
}

/* ================= OVERRIDES ================= */
@Override
protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException { processRequest(request, response); }

@Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException { processRequest(request, response); }


}
