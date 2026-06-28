#!/bin/bash

# Nombres: Sebastián Minda
# Breve explicación: Este programa solicita datos mediante read, los guarda en variables y los muestra en pantalla.

# Solicitar datos al usuario
echo -n "Ingrese su nombre completo: "
read nombre

echo -n "Ingrese la materia: "
read materia

echo -n "Ingrese el tema de la práctica: "
read tema

echo -n "Ingrese el número de práctica: "
read numero

# Guardar la fecha actual en una variable
fecha=$(date)

# Mostrar los datos ingresados
echo "----- DATOS DE LA PRÁCTICA -----"
echo "Nombre del estudiante: $nombre"
echo "Materia: $materia"
echo "Tema de la práctica: $tema"
echo "Número de práctica: $numero"
echo "Fecha de ejecución: $fecha"
