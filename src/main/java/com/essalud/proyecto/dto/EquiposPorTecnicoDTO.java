package com.essalud.proyecto.dto;

public class EquiposPorTecnicoDTO {
    private String tecnico;
    private int total;

    public EquiposPorTecnicoDTO(String tecnico, int total) {
        this.tecnico = tecnico;
        this.total = total;
    }

    public String getTecnico() {
        return tecnico;
    }

    public int getTotal() {
        return total;
    }
}
