package com.undext.maquinaria.dao;

import com.undext.maquinaria.model.Maquinaria;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Acceso a los datos de maquinaria. En esta evidencia se usa una lista
 * en memoria para centrarse en la codificacion de los servlets y los JSP;
 * en una siguiente evidencia esta clase se conectara a la base de datos
 * mediante JDBC.
 */
public class MaquinariaDAO {

    private static final List<Maquinaria> MAQUINARIAS = new ArrayList<>();
    private static final AtomicInteger CONTADOR = new AtomicInteger(1);

    static {
        MAQUINARIAS.add(new Maquinaria(CONTADOR.getAndIncrement(),
                "Retroexcavadora", "Caterpillar", "420F", "Disponible", "2026-10-02"));
        MAQUINARIAS.add(new Maquinaria(CONTADOR.getAndIncrement(),
                "Volqueta", "Renault", "K440", "En mantenimiento", "2026-09-18"));
        MAQUINARIAS.add(new Maquinaria(CONTADOR.getAndIncrement(),
                "Compactadora", "Dynapac", "CA2500D", "Disponible", "2026-11-05"));
    }

    public List<Maquinaria> listarTodas() {
        return new ArrayList<>(MAQUINARIAS);
    }

    public List<Maquinaria> listarPorEstado(String estado) {
        List<Maquinaria> resultado = new ArrayList<>();
        for (Maquinaria m : MAQUINARIAS) {
            if (m.getEstado().equalsIgnoreCase(estado)) {
                resultado.add(m);
            }
        }
        return resultado;
    }

    public Maquinaria registrar(String tipo, String marca, String modelo,
                                 String estado, String fechaRevision) {
        Maquinaria nueva = new Maquinaria(CONTADOR.getAndIncrement(),
                tipo, marca, modelo, estado, fechaRevision);
        MAQUINARIAS.add(nueva);
        return nueva;
    }
}
