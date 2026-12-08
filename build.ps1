# Builds the theme files from src/. Run:  powershell -ExecutionPolicy Bypass -File build.ps1
#
#   dist/apparent.css               the theme itself (what the main file imports)
#   Apparent.theme.css              settings + an @import of dist/apparent.css (auto-updates)
#   Apparent.offline.theme.css      settings + the whole theme in one file (no internet needed)

$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$Repo = 'slizsy/Apparent'   # your GitHub "user/repo"
$Version = '1.0.1'
# jsDelivr minifies the file on the fly when .min is added to its name.
$Import = "https://cdn.jsdelivr.net/gh/$Repo@main/dist/apparent.min.css"

$utf8 = New-Object System.Text.UTF8Encoding($false)
function Read-Src($name) { [IO.File]::ReadAllText((Join-Path $PSScriptRoot "src\$name"), $utf8).TrimEnd() }
function Write-Out($name, $text) {
    $path = Join-Path $PSScriptRoot $name
    New-Item -ItemType Directory -Force (Split-Path $path) | Out-Null
    [IO.File]::WriteAllText($path, ($text -replace "`r`n", "`n") + "`n", $utf8)
}

$meta = @"
/**
 * @name Apparent
 * @author $($Repo.Split('/')[0])
 * @version $Version
 * @description Glass for Discord that follows your Appearance settings: pick a colour theme and the glass, glow and accent change with it.
 * @source https://github.com/$Repo
 */
"@

$core = (Get-ChildItem (Join-Path $PSScriptRoot 'src') -Filter '*.css' | Where-Object Name -match '^\d' | Sort-Object Name | ForEach-Object { Read-Src $_.Name }) -join "`n`n"
$settings = Read-Src 'settings.css'

Write-Out 'dist\apparent.css' "/* Apparent $Version | https://github.com/$Repo | MIT */`n`n$core"
Write-Out 'Apparent.theme.css' "$meta`n`n@import url(`"$Import`");`n`n$settings"
Write-Out 'Apparent.offline.theme.css' "$meta`n`n$settings`n`n$core"

# Apparent + CreArts: CreArts' layout and modules, coloured by Apparent's glass.
$comboMeta = $meta.Replace(' * @name Apparent', ' * @name Apparent x CreArts').Replace(
    ' * @description ', ' * @description CreArts'' layout with Apparent''s glass. ')
$comboImports = Read-Src 'crearts\imports.css'
$bridge = Read-Src 'crearts\bridge.css'
Write-Out 'Apparent-CreArts.theme.css' "$comboMeta`n`n$comboImports`n`n$settings`n`n$core`n`n$bridge"

Write-Host "Built Apparent-CreArts.theme.css"
Write-Host "Built dist/apparent.css, Apparent.theme.css and Apparent.offline.theme.css for $Repo"
