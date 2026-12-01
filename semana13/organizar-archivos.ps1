<#
.SYNOPSIS
Organiza archivos locales por extension y exporta un resumen.

.DESCRIPTION
Genera 50 archivos de prueba en mezcla/, los clasifica en organized/ segun su
extension y escribe un resumen por categoria en resumen.csv.
Autor: Marvin Atahuichi
Fecha: 2026-02-15
Uso: pwsh ./organizar-archivos.ps1 [-WhatIf]
#>

[CmdletBinding(SupportsShouldProcess)]
param()

Set-StrictMode -Version Latest

$Base   = $PSScriptRoot
$Mezcla = Join-Path $Base "mezcla"
$Dest   = Join-Path $Base "organized"

if (Test-Path $Mezcla) { Remove-Item $Mezcla -Recurse -Force }
New-Item -ItemType Directory -Path $Mezcla | Out-Null

1..10 | ForEach-Object {
    New-Item -ItemType File -Path "$Mezcla/script$_.sh"   -Value "# script $_" -Force | Out-Null
    New-Item -ItemType File -Path "$Mezcla/nota$_.txt"    -Value "nota $_"     -Force | Out-Null
    New-Item -ItemType File -Path "$Mezcla/foto$_.jpg"    -Value "jpg $_"      -Force | Out-Null
    New-Item -ItemType File -Path "$Mezcla/evento$_.log"  -Value "log $_"      -Force | Out-Null
    New-Item -ItemType File -Path "$Mezcla/doc$_.md"      -Value "doc $_"      -Force | Out-Null
}

Write-Output "Archivos generados: $(@(Get-ChildItem $Mezcla).Count)"

New-Item -ItemType Directory -Force -Path `
    "$Dest/scripts", "$Dest/documentos", "$Dest/imagenes",
    "$Dest/registros", "$Dest/otros" | Out-Null

Get-ChildItem $Mezcla -File | Group-Object Extension | ForEach-Object {
    $ext = $_.Name
    $destino = switch ($ext) {
        ".sh"   { "$Dest/scripts" }
        ".txt"  { "$Dest/documentos" }
        ".md"   { "$Dest/documentos" }
        ".jpg"  { "$Dest/imagenes" }
        ".png"  { "$Dest/imagenes" }
        ".log"  { "$Dest/registros" }
        default { "$Dest/otros" }
    }
    if ($PSCmdlet.ShouldProcess("$($_.Count) archivo(s) $ext", "Mover a $destino")) {
        $_.Group | Move-Item -Destination $destino -Force
    }
}

if ($PSCmdlet.ShouldProcess("resumen.csv", "Exportar resumen")) {
    $resumen = Get-ChildItem $Dest -Directory | Select-Object `
        @{ Name = 'Categoria'; Expression = { $_.Name } },
        @{ Name = 'Cantidad';  Expression = { @(Get-ChildItem $_.FullName -File).Count } },
        @{ Name = 'Bytes';     Expression = { (Get-ChildItem $_.FullName -File | Measure-Object Length -Sum).Sum } }

    $resumen | Export-Csv -Path (Join-Path $PSScriptRoot "resumen.csv") -NoTypeInformation
    $resumen | Format-Table -AutoSize | Out-String | Write-Output
}
