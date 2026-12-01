<#
.SYNOPSIS
Analisis de un registro de acceso web usando objetos.

.DESCRIPTION
Convierte cada linea de acceso.log en un objeto con propiedades y responde
preguntas agrupando y filtrando esos objetos.
Autor: Marvin Atahuichi
Fecha: 2026-02-15
#>

param(
    [string]$Log = "./acceso.log"
)

Write-Output "=== Analisis de $Log ==="
