
package modelo;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalTime;

public class DetalleCarrito {

    private long idDetalleCarrito;
    private long idCarrito;
    private long idFuncion;
    private long idAsiento;

    private String tituloPelicula;
    private String nombreAsiento;

    private LocalDate fechaFuncion;
    private LocalTime horaFuncion;

    private int cantidad;
    private BigDecimal precioUnitario;

    public DetalleCarrito() {
    }

    public long getIdDetalleCarrito() {
        return idDetalleCarrito;
    }

    public void setIdDetalleCarrito(long idDetalleCarrito) {
        this.idDetalleCarrito = idDetalleCarrito;
    }

    public long getIdCarrito() {
        return idCarrito;
    }

    public void setIdCarrito(long idCarrito) {
        this.idCarrito = idCarrito;
    }

    public long getIdFuncion() {
        return idFuncion;
    }

    public void setIdFuncion(long idFuncion) {
        this.idFuncion = idFuncion;
    }

    public long getIdAsiento() {
        return idAsiento;
    }

    public void setIdAsiento(long idAsiento) {
        this.idAsiento = idAsiento;
    }

    public String getTituloPelicula() {
        return tituloPelicula;
    }

    public void setTituloPelicula(String tituloPelicula) {
        this.tituloPelicula = tituloPelicula;
    }

    public String getNombreAsiento() {
        return nombreAsiento;
    }

    public void setNombreAsiento(String nombreAsiento) {
        this.nombreAsiento = nombreAsiento;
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

    public int getCantidad() {
        return cantidad;
    }

    public void setCantidad(int cantidad) {
        this.cantidad = cantidad;
    }

    public BigDecimal getPrecioUnitario() {
        return precioUnitario;
    }

    public void setPrecioUnitario(BigDecimal precioUnitario) {
        this.precioUnitario = precioUnitario;
    }

    public BigDecimal getSubtotal() {
        return precioUnitario.multiply(
                BigDecimal.valueOf(cantidad)
        );
    }
}
