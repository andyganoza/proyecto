	package com.essalud.proyecto.beans;
	
	import java.sql.Timestamp;
	
	public class Tecnico {
	
	    private int idTecnico;
	    private String codigoTecnico;
	    private String dni;
	    private String nombrePila;
	    private String nombreCompleto;
	    private String especialidad;
	    private String telefono;
	    private String email;
	    private String estado;
	    private Timestamp fechaRegistro;
	
	    public Tecnico() {
	    }
	
	    public Tecnico(String codigoTecnico, String dni, String nombrePila, String nombreCompleto,
	                   String especialidad, String telefono, String email, String estado) {
	
	        this.codigoTecnico = codigoTecnico;
	        this.dni = dni;
	        this.nombrePila = nombrePila;
	        this.nombreCompleto = nombreCompleto;
	        this.especialidad = especialidad;
	        this.telefono = telefono;
	        this.email = email;
	        this.estado = estado;
	    }
	
	    public int getIdTecnico() {
	        return idTecnico;
	    }
	
	    public void setIdTecnico(int idTecnico) {
	        this.idTecnico = idTecnico;
	    }
	
	    public String getCodigoTecnico() {
	        return codigoTecnico;
	    }
	
	    public void setCodigoTecnico(String codigoTecnico) {
	        this.codigoTecnico = codigoTecnico;
	    }
	
	    public String getDni() {
	        return dni;
	    }
	
	    public void setDni(String dni) {
	        this.dni = dni;
	    }
	
	    public String getNombrePila() {
	        return nombrePila;
	    }
	
	    public void setNombrePila(String nombrePila) {
	        this.nombrePila = nombrePila;
	    }
	
	    public String getNombreCompleto() {
	        return nombreCompleto;
	    }
	
	    public void setNombreCompleto(String nombreCompleto) {
	        this.nombreCompleto = nombreCompleto;
	    }
	
	    public String getEspecialidad() {
	        return especialidad;
	    }
	
	    public void setEspecialidad(String especialidad) {
	        this.especialidad = especialidad;
	    }
	
	    public String getTelefono() {
	        return telefono;
	    }
	
	    public void setTelefono(String telefono) {
	        this.telefono = telefono;
	    }
	
	    public String getEmail() {
	        return email;
	    }
	
	    public void setEmail(String email) {
	        this.email = email;
	    }
	
	    public String getEstado() {
	        return estado;
	    }
	
	    public void setEstado(String estado) {
	        this.estado = estado;
	    }
	
	    public Timestamp getFechaRegistro() {
	        return fechaRegistro;
	    }
	
	    public void setFechaRegistro(Timestamp fechaRegistro) {
	        this.fechaRegistro = fechaRegistro;
	    }
	}
