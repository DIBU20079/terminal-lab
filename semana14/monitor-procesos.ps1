<#
.SYNOPSIS
Monitorea los procesos en ejecucion y exporta un reporte a CSV.

.DESCRIPTION
Muestra los procesos que mas memoria consumen, cuenta las instancias de cada
programa, ejecuta una consulta en segundo plano y exporta los datos a CSV.
Autor: Marvin Atahuichi
Fecha: 2026-02-15
#>

param(
    [int]$Top = 10,
    [string]$Salida = "procesos.csv"
)

$procs = Get-Process | Select-Object `
    Id,
    ProcessName,
    CPU,
    @{ Name = 'MemMB'; Expression = { [math]::Round($_.WorkingSet64 / 1MB, 2) } }

Write-Output "=== $Top procesos con mas memoria ==="
$procs | Sort-Object MemMB -Descending | Select-Object -First $Top |
    Format-Table -AutoSize | Out-String | Write-Output

Write-Output "=== Proceso con mas memoria ==="
$procs | Sort-Object MemMB -Descending | Select-Object -First 1 |
    Format-Table -AutoSize | Out-String | Write-Output

Write-Output "=== Programas con mas instancias ==="
$procs | Group-Object ProcessName | Sort-Object Count -Descending |
    Select-Object -First $Top Count, Name |
    Format-Table -AutoSize | Out-String | Write-Output

Write-Output "=== Consulta en segundo plano ==="
$job = Start-Job -ScriptBlock { (Get-Process).Count }
Wait-Job $job | Out-Null
$conteo = Receive-Job $job
Remove-Job $job
Write-Output "Procesos contados en el job: $conteo"
Write-Output ""

Write-Output "=== Exportacion ==="
# Se exportan los objetos, nunca la tabla ya formateada
$procs | Sort-Object MemMB -Descending |
    Select-Object Id, ProcessName, CPU, MemMB |
    Export-Csv -Path (Join-Path $PSScriptRoot $Salida) -NoTypeInformation
Write-Output "Exportado a $Salida ($($procs.Count) filas)"
