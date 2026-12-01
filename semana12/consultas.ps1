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

function Get-CategoriasUnicas {
    $datos | Select-Object -ExpandProperty Categoria -Unique | Sort-Object
}

function Get-Totales {
    $datos | Measure-Object Valor -Sum -Average -Maximum -Minimum |
        Select-Object Count, Sum, Average, Maximum, Minimum
}

Write-Output "=== 1. Filas con Valor mayor que 100 ==="
Get-SobreUmbral | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "=== 2. Proyeccion con columna calculada ==="
Get-ConColumnaCalculada | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "=== 3. Resumen por categoria ==="
Get-ResumenPorCategoria | Sort-Object Categoria |
    Format-Table -AutoSize | Out-String | Write-Output

Write-Output "=== 4. Categoria A con Valor mayor que 50 ==="
Get-DosCondiciones | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "=== 5. Categorias distintas, ordenadas ==="
# Sin Format-Table: sobre cadenas mostraria la columna Length, no el valor
Get-CategoriasUnicas | Out-String | Write-Output

Write-Output "=== 6. Totales del conjunto ==="
Get-Totales | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "Consultas completadas."
