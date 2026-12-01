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

$patron = '^(\S+) \S+ \S+ \[\d+/\w+/\d+:(\d{2}):\d{2}:\d{2} [^\]]+\] "\S+ (\S+) [^"]+" (\d{3}) (\d+)'

$registros = Get-Content $Log | ForEach-Object {
    if ($_ -match $patron) {
        [PSCustomObject]@{
            IP      = $Matches[1]
            Hora    = $Matches[2]
            Recurso = $Matches[3]
            Estado  = [int]$Matches[4]
            Bytes   = [int]$Matches[5]
        }
    }
}

Write-Output "Registros leidos: $($registros.Count)"
Write-Output ""
