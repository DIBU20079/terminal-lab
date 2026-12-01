<#
.SYNOPSIS
Seis consultas sobre datos.csv.

.DESCRIPTION
Filtra, proyecta, agrupa y agrega usando Where-Object, Select-Object,
Sort-Object, Group-Object y Measure-Object.
Autor: Marvin Atahuichi
Fecha: 2026-02-15
Uso: pwsh ./consultas.ps1 [-Csv <ruta>]
#>

param(
    [string]$Csv = "./datos.csv"
)

$datos = Import-Csv $Csv | ForEach-Object {
    [PSCustomObject]@{
        Id        = [int]$_.Id
        Nombre    = $_.Nombre
        Categoria = $_.Categoria
        Valor     = [int]$_.Valor
    }
}

Write-Output "=== Filas leidas: $($datos.Count) ==="
Write-Output ""

function Get-SobreUmbral {
    $datos | Where-Object Valor -gt 100 | Sort-Object Valor -Descending
}

function Get-ConColumnaCalculada {
    $datos | Select-Object Nombre, Valor, @{ Name = 'Doble'; Expression = { $_.Valor * 2 } }
}

function Get-ResumenPorCategoria {
    $datos | Group-Object Categoria | Select-Object `
        @{ Name = 'Categoria'; Expression = { $_.Name } },
        Count,
        @{ Name = 'Total';     Expression = { ($_.Group | Measure-Object Valor -Sum).Sum } },
        @{ Name = 'Promedio';  Expression = { [math]::Round(($_.Group | Measure-Object Valor -Average).Average, 1) } }
}

function Get-DosCondiciones {
    $datos | Where-Object { $_.Valor -gt 50 -and $_.Categoria -eq 'A' }
}
