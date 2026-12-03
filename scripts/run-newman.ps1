param(
    [string]$Collection = "postman/HW06_Collection.json",
    [string]$Environment = "postman/environments/local.json",
    [string]$Report = "reports/newman/newman-report.html"
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command newman -ErrorAction SilentlyContinue)) {
    throw "Newman was not found. Install it with: npm install -g newman newman-reporter-htmlextra"
}
if (-not (Test-Path $Collection)) {
    throw "Collection not found: $Collection. Export your real Postman collection first."
}
if (-not (Test-Path $Environment)) {
    throw "Environment not found: $Environment. Copy local.template.json to local.json and configure it."
}

$reportDir = Split-Path -Parent $Report
New-Item -ItemType Directory -Force -Path $reportDir | Out-Null

newman run $Collection `
    --environment $Environment `
    --reporters cli,htmlextra `
    --reporter-htmlextra-export $Report

if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}
