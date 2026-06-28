#!/bin/bash

# Nombres: Sebastián Minda
# Breve explicación: Este programa solicita el nombre del usuario, lo guarda en una variable y muestra un mensaje de bienvenida.

# Solicitar el nombre al usuario
echo -n "Deme su nombre: "
read nom

# Mostrar mensaje usando la variable ingresada
echo "Bienvenido $nom"
