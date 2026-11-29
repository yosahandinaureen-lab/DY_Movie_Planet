
package modelo;

public class Asiento {

    private long idAsiento;
    private long idSala;
    private String fila;
    private int numero;
    private String tipo;
    private String disponibilidad;

    public Asiento() {
    }

    public Asiento(long idAsiento, long idSala,
                   String fila, int numero,
                   String tipo, String disponibilidad) {
        this.idAsiento = idAsiento;
        this.idSala = idSala;
        this.fila = fila;
        this.numero = numero;
        this.tipo = tipo;
        this.disponibilidad = disponibilidad;
    }

    public long getIdAsiento() {
        return idAsiento;
    }

    public void setIdAsiento(long idAsiento) {
        this.idAsiento = idAsiento;
    }

    public long getIdSala() {
        return idSala;
    }

    public void setIdSala(long idSala) {
        this.idSala = idSala;
    }

    public String getFila() {
        return fila;
    }

    public void setFila(String fila) {
        this.fila = fila;
    }

    public int getNumero() {
        return numero;
    }

    public void setNumero(int numero) {
        this.numero = numero;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public String getDisponibilidad() {
        return disponibilidad;
    }

    public void setDisponibilidad(String disponibilidad) {
        this.disponibilidad = disponibilidad;
    }

    public String getNombreAsiento() {
        return fila + numero;
    }
}

