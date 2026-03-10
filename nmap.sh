#!/bin/bash

sin_color='\033[0m'
rojo='\033[0;31m'
cyan_luminoso='\033[1;36m'

# Verificar root
if [ "$(id -u)" -ne 0 ]; then
    echo -e "${rojo}Debes ser usuario root para ejecutar el script${sin_color}"
    exit 1
fi

# Verificar si nmap está instalado
if ! command -v nmap &> /dev/null; then
    echo -e "${rojo}Nmap no está instalado.${sin_color}"
    exit 1
fi

clear
read -p "Introduce la IP a escanear: " ip

while true; do
    echo -e "\n1) Escaneo rápido pero ruidoso"
    echo "2) Escaneo normal"
    echo "3) Escaneo silencioso (puede tardar más)"
    echo "4) Escaneo de servicios y versiones"
    echo "5) Salir"
    echo
    read -p "Selecciona una opción: " opcion

    case $opcion in
        1)
            clear
            echo "Escaneando..."
            nmap -p- --min-rate 5000 -T5 -sS -Pn -n -v "$ip" > escaneo_rapido.txt
            echo -e "${cyan_luminoso}Reporte guardado en escaneo_rapido.txt${sin_color}"
            ;;
        2)
            clear
            echo "Escaneando..."
            nmap -sS -T3 "$ip" > escaneo_normal.txt
            echo -e "${cyan_luminoso}Reporte guardado en escaneo_normal.txt${sin_color}"
            ;;
        3)
            clear
            echo "Escaneando..."
            nmap -sS -T2 -Pn -n "$ip" > escaneo_silencioso.txt
            echo -e "${cyan_luminoso}Reporte guardado en escaneo_silencioso.txt${sin_color}"
            ;;
        4)
            clear
            echo "Escaneando servicios y versiones..."
            nmap -sV -sC "$ip" > escaneo_servicios.txt
            echo -e "${cyan_luminoso}Reporte guardado en escaneo_servicios.txt${sin_color}"
            ;;
        5)
            echo "Saliendo..."
            exit 0
            ;;
        *)
            echo -e "${rojo}Opción inválida${sin_color}"
            ;;
    esac
done
