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

Write-Output "=== Top 5 IP con mas peticiones ==="
$registros |
    Group-Object IP |
    Sort-Object Count -Descending |
    Select-Object -First 5 Name, Count |
    Format-Table -AutoSize | Out-String | Write-Output

Write-Output "=== Conteo por codigo de estado ==="
$registros |
    Group-Object Estado |
    Sort-Object Name |
    Select-Object Name, Count |
    Format-Table -AutoSize | Out-String | Write-Output

Write-Output "=== Peticiones con error 500 ==="
$registros |
    Where-Object Estado -eq 500 |
    Select-Object Hora, IP, Recurso |
    Format-Table -AutoSize | Out-String | Write-Output

Write-Output "=== Hora pico ==="
$registros |
    Group-Object Hora |
    Sort-Object Count -Descending |
    Select-Object -First 1 Name, Count |
    Format-Table -AutoSize | Out-String | Write-Output

Write-Output "=== Trafico total ==="
$trafico = $registros | Measure-Object Bytes -Sum -Average -Maximum
Write-Output "Total bytes: $($trafico.Sum)"
Write-Output "Promedio bytes: $([math]::Round($trafico.Average, 2))"
Write-Output "Maximo bytes: $($trafico.Maximum)"
