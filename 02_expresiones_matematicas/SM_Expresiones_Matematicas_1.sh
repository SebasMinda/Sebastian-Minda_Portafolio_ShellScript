#!/bin/bash

# Nombres: Sebastián Minda
# Breve explicación: Este programa solicita dos números al usuario y calcula su suma.

# Solicitar dos números al usuario
read -p "Ingrese dos números a sumar: " a b

# Realizar la suma de los dos números
cant=$(($a + $b))

# Mostrar el resultado
echo "La suma de $a con $b es: $cant"
