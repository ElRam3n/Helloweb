package modelo;

import java.time.LocalDate;
import java.time.Period;

public class Estudiante {

    private String nombre;
    private LocalDate fechaNacimiento;

    public Estudiante() {
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public LocalDate getFechaNacimiento() {
        return fechaNacimiento;
    }

    
    public void setFechaNacimiento(String fecha) {
        this.fechaNacimiento = LocalDate.parse(fecha);
    }


    public int getEdad() {
        return Period.between(fechaNacimiento, LocalDate.now()).getYears();
    }
}