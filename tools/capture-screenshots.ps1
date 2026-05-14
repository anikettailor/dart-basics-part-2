# tools/capture-screenshots.ps1
#
# Generates terminal-style PNG screenshots of each program's output.
# Run from the project root:
#
#     powershell -ExecutionPolicy Bypass -File tools\capture-screenshots.ps1
#
# Output files land in screenshots/ with the names referenced by README.md.

$ErrorActionPreference = 'Continue'

Add-Type -AssemblyName System.Drawing
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

if (-not (Test-Path 'pubspec.yaml')) {
    Write-Error "Run this script from the project root (where pubspec.yaml lives)."
    exit 1
}

if (-not (Test-Path 'screenshots')) {
    New-Item -ItemType Directory -Path 'screenshots' | Out-Null
}

# --- Definitions ---------------------------------------------------------

$shots = @(
    @{ Cmd = 'dart run bin/functions.dart';   Out = 'screenshots/01-functions.png' },
    @{ Cmd = 'dart run bin/collections.dart'; Out = 'screenshots/02-collections.png' },
    @{ Cmd = 'dart run bin/strings.dart';     Out = 'screenshots/03-strings.png' },
    @{ Cmd = 'dart run bin/oop.dart';         Out = 'screenshots/04-oop.png' },
    @{ Cmd = 'dart test --reporter=expanded'; Out = 'screenshots/05-tests.png' }
)

# --- Helpers -------------------------------------------------------------

function New-OutputImage {
    param(
        [Parameter(Mandatory)] [string]$Header,
        [Parameter(Mandatory)] [string]$Body,
        [Parameter(Mandatory)] [string]$Path
    )

    $combined = $Header + "`r`n" + $Body.TrimEnd()
    # Convert progress-style lone CRs into proper line breaks so the
    # `dart test` runner's overwriting progress shows as separate lines.
    $combined = $combined -replace "`r(?!`n)", "`r`n"
    $lines = $combined -split "`r`n"

    $font = New-Object System.Drawing.Font 'Consolas', 11, ([System.Drawing.FontStyle]::Regular)

    # Probe surface to measure text dimensions.
    $probe = New-Object System.Drawing.Bitmap 10, 10
    $pg = [System.Drawing.Graphics]::FromImage($probe)

    $maxW = 600
    foreach ($l in $lines) {
        if ([string]::IsNullOrEmpty($l)) { continue }
        $w = [int][Math]::Ceiling($pg.MeasureString($l, $font).Width)
        if ($w -gt $maxW) { $maxW = $w }
    }
    $lh = [int][Math]::Ceiling($pg.MeasureString('Mg', $font).Height)

    $pg.Dispose()
    $probe.Dispose()

    $padX = 24
    $padY = 18
    $W = $maxW + 2 * $padX
    $H = $lh * $lines.Count + 2 * $padY

    $bmp = New-Object System.Drawing.Bitmap $W, $H
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit

    # Dark background that resembles a default PowerShell window.
    $g.Clear([System.Drawing.Color]::FromArgb(12, 12, 12))
    $brush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(204, 204, 204))

    $y = $padY
    foreach ($l in $lines) {
        $g.DrawString($l, $font, $brush, [single]$padX, [single]$y)
        $y += $lh
    }

    $bmp.Save($Path, [System.Drawing.Imaging.ImageFormat]::Png)

    $g.Dispose()
    $bmp.Dispose()
    $brush.Dispose()
    $font.Dispose()
}

function Invoke-Captured {
    param([string]$CommandLine)

    $parts = $CommandLine -split ' '
    $exe = $parts[0]
    $cmdArgs = @()
    if ($parts.Length -gt 1) {
        $cmdArgs = $parts[1..($parts.Length - 1)]
    }
    return (& $exe @cmdArgs 2>&1 | Out-String)
}

# --- Capture loop --------------------------------------------------------

foreach ($shot in $shots) {
    Write-Host "Capturing $($shot.Cmd) ..."
    $output = Invoke-Captured -CommandLine $shot.Cmd
    $header = "PS C:\...\dartbasicspart2> $($shot.Cmd)"
    New-OutputImage -Header $header -Body $output -Path $shot.Out
    Write-Host "  -> $($shot.Out)"
}

Write-Host ""
Write-Host "All 5 screenshots generated in 'screenshots/'."
