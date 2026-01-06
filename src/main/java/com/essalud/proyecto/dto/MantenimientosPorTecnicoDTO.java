package com.essalud.proyecto.dto;

public class MantenimientosPorTecnicoDTO {
    
    private String tecnico;
    private String codigoTecnico;
    private int totalMantenimientos;
    private int preventivos;
    private int correctivos;
    private int pendientes;
    private int completados;

    // Constructor básico
    public MantenimientosPorTecnicoDTO(String tecnico, int totalMantenimientos) {
        this.tecnico = tecnico;
        this.totalMantenimientos = totalMantenimientos;
    }

    // Constructor completo
    public MantenimientosPorTecnicoDTO(String tecnico, String codigoTecnico, 
                                        int totalMantenimientos, int preventivos, 
                                        int correctivos, int pendientes, int completados) {
        this.tecnico = tecnico;
        this.codigoTecnico = codigoTecnico;
        this.totalMantenimientos = totalMantenimientos;
        this.preventivos = preventivos;
        this.correctivos = correctivos;
        this.pendientes = pendientes;
        this.completados = completados;
    }

    // Getters y Setters
    public String getTecnico() {
        return tecnico;
    }

    public void setTecnico(String tecnico) {
        this.tecnico = tecnico;
    }

    public String getCodigoTecnico() {
        return codigoTecnico;
    }

    public void setCodigoTecnico(String codigoTecnico) {
        this.codigoTecnico = codigoTecnico;
    }

    public int getTotalMantenimientos() {
        return totalMantenimientos;
    }

    public void setTotalMantenimientos(int totalMantenimientos) {
        this.totalMantenimientos = totalMantenimientos;
    }

    public int getPreventivos() {
        return preventivos;
    }

    public void setPreventivos(int preventivos) {
        this.preventivos = preventivos;
    }

    public int getCorrectivos() {
        return correctivos;
    }

    public void setCorrectivos(int correctivos) {
        this.correctivos = correctivos;
    }

    public int getPendientes() {
        return pendientes;
    }

    public void setPendientes(int pendientes) {
        this.pendientes = pendientes;
    }

    public int getCompletados() {
        return completados;
    }

    public void setCompletados(int completados) {
        this.completados = completados;
    }
}