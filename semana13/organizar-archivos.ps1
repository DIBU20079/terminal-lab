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
