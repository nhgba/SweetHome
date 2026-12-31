$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$lib = Join-Path $root "Sweet_Home_-war\lib"
New-Item -ItemType Directory -Force -Path $lib | Out-Null

$downloads = @(
    @{ Name = "pdfbox-app-2.0.35.jar"; Url = "https://archive.apache.org/dist/pdfbox/2.0.35/pdfbox-app-2.0.35.jar" },
    @{ Name = "gson-2.9.0.jar"; Url = "https://repo.maven.apache.org/maven2/com/google/code/gson/gson/2.9.0/gson-2.9.0.jar" }
)
foreach ($item in $downloads) {
    $target = Join-Path $lib $item.Name
    if (-not (Test-Path $target)) {
        Write-Host "Downloading $($item.Name)..."
        Invoke-WebRequest -Uri $item.Url -OutFile $target
    }
    if ((Get-Item $target).Length -lt 10000) {
        throw "File $($item.Name) appears incomplete. Please rerun setup."
    }
}
Write-Host "Dependencies are ready. Open Sweet_Home_ in NetBeans, then Clean and Build."
