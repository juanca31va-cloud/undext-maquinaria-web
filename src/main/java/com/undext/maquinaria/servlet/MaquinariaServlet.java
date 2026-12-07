package com.undext.maquinaria.servlet;

import com.undext.maquinaria.dao.MaquinariaDAO;
import com.undext.maquinaria.model.Maquinaria;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * Servlet encargado de listar y registrar maquinaria.
 *
 * - doGet: muestra el listado completo, o filtrado por estado cuando
 *   se recibe el parametro "estado" por la URL (?estado=Disponible).
 * - doPost: procesa el formulario HTML de registro de una nueva maquina.
 */
@WebServlet("/maquinaria")
public class MaquinariaServlet extends HttpServlet {

    private final MaquinariaDAO dao = new MaquinariaDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String estado = request.getParameter("estado");

        List<Maquinaria> lista;
        if (estado != null && !estado.trim().isEmpty()) {
            lista = dao.listarPorEstado(estado);
        } else {
            lista = dao.listarTodas();
        }

        request.setAttribute("listaMaquinaria", lista);
        request.setAttribute("filtroEstado", estado);

        request.getRequestDispatcher("/WEB-INF/jsp/listado.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String tipo = request.getParameter("tipo");
        String marca = request.getParameter("marca");
        String modelo = request.getParameter("modelo");
        String estado = request.getParameter("estado");
        String fechaRevision = request.getParameter("fechaRevision");

        if (esVacio(tipo) || esVacio(marca) || esVacio(modelo) || esVacio(estado)) {
            request.setAttribute("mensajeError",
                    "Todos los campos marcados con * son obligatorios.");
            request.getRequestDispatcher("/WEB-INF/jsp/registrar.jsp")
                    .forward(request, response);
            return;
        }

        Maquinaria registrada = dao.registrar(tipo, marca, modelo, estado, fechaRevision);

        request.setAttribute("mensajeExito",
                "Maquinaria registrada correctamente con el codigo " + registrada.getId() + ".");
        request.setAttribute("listaMaquinaria", dao.listarTodas());

        request.getRequestDispatcher("/WEB-INF/jsp/listado.jsp")
                .forward(request, response);
    }

    private boolean esVacio(String valor) {
        return valor == null || valor.trim().isEmpty();
    }
}
