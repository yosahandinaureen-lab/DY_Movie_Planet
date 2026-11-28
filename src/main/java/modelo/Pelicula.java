
package modelo;

import java.time.LocalDate;

public class Pelicula {

    private long idPelicula;
    private String titulo;
    private String sinopsis;
    private int duracionMin;
    private String clasificacion;
    private String idiomaOriginal;
    private String posterUrl;
    private String trailerUrl;
    private LocalDate fechaEstreno;
    private String estado;

    public Pelicula() {
    }

    public Pelicula(long idPelicula, String titulo,
                    String sinopsis, int duracionMin,
                    String clasificacion, String idiomaOriginal,
                    String posterUrl, String trailerUrl,
                    LocalDate fechaEstreno, String estado) {

        this.idPelicula = idPelicula;
        this.titulo = titulo;
        this.sinopsis = sinopsis;
        this.duracionMin = duracionMin;
        this.clasificacion = clasificacion;
        this.idiomaOriginal = idiomaOriginal;
        this.posterUrl = posterUrl;
        this.trailerUrl = trailerUrl;
        this.fechaEstreno = fechaEstreno;
        this.estado = estado;
    }

    public long getIdPelicula() {
        return idPelicula;
    }

    public void setIdPelicula(long idPelicula) {
        this.idPelicula = idPelicula;
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public String getSinopsis() {
        return sinopsis;
    }

    public void setSinopsis(String sinopsis) {
        this.sinopsis = sinopsis;
    }

    public int getDuracionMin() {
        return duracionMin;
    }

    public void setDuracionMin(int duracionMin) {
        this.duracionMin = duracionMin;
    }

    public String getClasificacion() {
        return clasificacion;
    }

    public void setClasificacion(String clasificacion) {
        this.clasificacion = clasificacion;
    }

    public String getIdiomaOriginal() {
        return idiomaOriginal;
    }

    public void setIdiomaOriginal(String idiomaOriginal) {
        this.idiomaOriginal = idiomaOriginal;
    }

    public String getPosterUrl() {
        return posterUrl;
    }

    public void setPosterUrl(String posterUrl) {
        this.posterUrl = posterUrl;
    }

    public String getTrailerUrl() {
        return trailerUrl;
    }

    public void setTrailerUrl(String trailerUrl) {
        this.trailerUrl = trailerUrl;
    }

    public LocalDate getFechaEstreno() {
        return fechaEstreno;
    }

    public void setFechaEstreno(LocalDate fechaEstreno) {
        this.fechaEstreno = fechaEstreno;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }
}

