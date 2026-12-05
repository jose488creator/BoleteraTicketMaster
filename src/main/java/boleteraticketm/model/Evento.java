package boleteraticketm.model;

import java.sql.Timestamp;

public class Evento {
    private int id;
    private String titulo;
    private String descripcion;
    private Timestamp fechaHora; // Usamos Timestamp para guardar fecha y hora
    private int idCategoria;
    private int idSede;

    // Constructor vacío
    public Evento() {
    }

    // Constructor con parámetros
    public Evento(int id, String titulo, String descripcion, Timestamp fechaHora, int idCategoria, int idSede) {
        this.id = id;
        this.titulo = titulo;
        this.descripcion = descripcion;
        this.fechaHora = fechaHora;
        this.idCategoria = idCategoria;
        this.idSede = idSede;
    }

    // --- GETTERS Y SETTERS ---
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTitulo() { return titulo; }
    public void setTitulo(String titulo) { this.titulo = titulo; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public Timestamp getFechaHora() { return fechaHora; }
    public void setFechaHora(Timestamp fechaHora) { this.fechaHora = fechaHora; }

    public int getIdCategoria() { return idCategoria; }
    public void setIdCategoria(int idCategoria) { this.idCategoria = idCategoria; }

    public int getIdSede() { return idSede; }
    public void setIdSede(int idSede) { this.idSede = idSede; }
}