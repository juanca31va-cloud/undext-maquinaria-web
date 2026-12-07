package com.undext.maquinaria.model;

/**
 * Representa un equipo de maquinaria dentro del inventario
 * de UNDEXT S.A.S.
 */
public class Maquinaria {

    private int id;
    private String tipo;
    private String marca;
    private String modelo;
    private String estado;
    private String fechaRevision;

    public Maquinaria() {
    }

    public Maquinaria(int id, String tipo, String marca, String modelo,
                       String estado, String fechaRevision) {
        this.id = id;
        this.tipo = tipo;
        this.marca = marca;
        this.modelo = modelo;
        this.estado = estado;
        this.fechaRevision = fechaRevision;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public String getMarca() {
        return marca;
    }

    public void setMarca(String marca) {
        this.marca = marca;
    }

    public String getModelo() {
        return modelo;
    }

    public void setModelo(String modelo) {
        this.modelo = modelo;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public String getFechaRevision() {
        return fechaRevision;
    }

    public void setFechaRevision(String fechaRevision) {
        this.fechaRevision = fechaRevision;
    }
}
