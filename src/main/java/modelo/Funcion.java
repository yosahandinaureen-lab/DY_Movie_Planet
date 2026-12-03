
package modelo;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalTime;

public class Funcion {

    private long idFuncion;
    private long idPelicula;
    private long idSala;
    private LocalDate fechaFuncion;
    private LocalTime horaFuncion;
    private BigDecimal precio;
    private String estado;

    // Nuevos atributos para mostrar nombres en administración
    private String tituloPelicula;
    private String nombreSala;

    public Funcion() {
    }

    public Funcion(long idFuncion, long idPelicula,
                   long idSala, LocalDate fechaFuncion,
                   LocalTime horaFuncion, BigDecimal precio,
                   String estado) {

        this.idFuncion = idFuncion;
        this.idPelicula = idPelicula;
        this.idSala = idSala;
        this.fechaFuncion = fechaFuncion;
        this.horaFuncion = horaFuncion;
        this.precio = precio;
        this.estado = estado;
    }

    public long getIdFuncion() {
        return idFuncion;
    }

    public void setIdFuncion(long idFuncion) {
        this.idFuncion = idFuncion;
    }

    public long getIdPelicula() {
        return idPelicula;
    }

    public void setIdPelicula(long idPelicula) {
        this.idPelicula = idPelicula;
    }

    public long getIdSala() {
        return idSala;
    }

    public void setIdSala(long idSala) {
        this.idSala = idSala;
    }

    public LocalDate getFechaFuncion() {
        return fechaFuncion;
    }

    public void setFechaFuncion(LocalDate fechaFuncion) {
        this.fechaFuncion = fechaFuncion;
    }

    public LocalTime getHoraFuncion() {
        return horaFuncion;
    }

    public void setHoraFuncion(LocalTime horaFuncion) {
        this.horaFuncion = horaFuncion;
    }

    public BigDecimal getPrecio() {
        return precio;
    }

    public void setPrecio(BigDecimal precio) {
        this.precio = precio;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    // Getters y setters de los nuevos atributos

    public String getTituloPelicula() {
        return tituloPelicula;
    }

    public void setTituloPelicula(String tituloPelicula) {
        this.tituloPelicula = tituloPelicula;
    }

    public String getNombreSala() {
        return nombreSala;
    }

    public void setNombreSala(String nombreSala) {
        this.nombreSala = nombreSala;
    }
}
