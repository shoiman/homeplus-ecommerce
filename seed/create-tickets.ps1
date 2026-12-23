# Creates demo labels and tickets in GitHub Issues. Safe to run again:
# tickets that already exist (same title) are not created twice.
# Run: powershell -ExecutionPolicy Bypass -File seed\create-tickets.ps1
param(
    [string]$Repo = "shoiman/homeplus-ecommerce",
    [int]$BoardWaitSeconds = 30
)

$ErrorActionPreference = "Stop"

function Assert-Gh([string]$Step) {
    if ($LASTEXITCODE -ne 0) { throw "GitHub CLI failed: $Step" }
}

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw "GitHub CLI is not installed. Run: winget install --id GitHub.cli"
}

$ticketsDir = Join-Path $PSScriptRoot "tickets"
$tickets = Get-Content (Join-Path $PSScriptRoot "tickets.json") -Raw | ConvertFrom-Json

# 1. Labels
$labels = [ordered]@{
    "bug" = "d73a4a"; "feature" = "a2eeef"; "incident" = "b60205"; "decision" = "5319e7"
    "priority:high" = "d93f0b"; "priority:medium" = "fbca04"; "priority:low" = "c2e0c6"
    "component:coupons" = "1d76db"; "component:promotions" = "1d76db"; "component:checkout" = "1d76db"
    "component:orders" = "1d76db"; "component:catalog" = "1d76db"
}
foreach ($name in $labels.Keys) {
    gh label create $name --repo $Repo --color $labels[$name] --force | Out-Null
    Assert-Gh "label $name"
}
Write-Host "Labels are ready"

# 2. Existing tickets, to avoid duplicates
$json = gh issue list --repo $Repo --state all --limit 1000 --json number,title,state
Assert-Gh "list issues"
$known = @{}
foreach ($issue in (($json -join "`n") | ConvertFrom-Json)) { $known[$issue.title] = $issue }

# 3. Create tickets
$toClose = @()
foreach ($t in $tickets) {
    if ($known.ContainsKey($t.title)) {
        $number = $known[$t.title].number
        $isOpen = $known[$t.title].state -eq "OPEN"
        Write-Host "Exists  #$number $($t.title)"
    } else {
        $url = gh issue create --repo $Repo --title $t.title --body-file (Join-Path $ticketsDir "$($t.file).md") --label ($t.labels -join ",")
        Assert-Gh "create $($t.title)"
        $number = (@($url)[-1] -split "/")[-1]
        $isOpen = $true
        Write-Host "Created #$number $($t.title)"
        Start-Sleep -Seconds 1
    }
    if ($t.closed -and $isOpen) { $toClose += [pscustomobject]@{ Number = $number; File = $t.file } }
}

# 4. Close the old ones. Wait first, so the board adds them before they are closed.
if ($toClose.Count -gt 0) {
    Write-Host "Waiting $BoardWaitSeconds seconds for the board"
    Start-Sleep -Seconds $BoardWaitSeconds
    foreach ($c in $toClose) {
        gh issue comment $c.Number --repo $Repo --body-file (Join-Path $ticketsDir "$($c.File).resolution.md") | Out-Null
        Assert-Gh "comment #$($c.Number)"
        gh issue close $c.Number --repo $Repo --reason completed
        Assert-Gh "close #$($c.Number)"
        Start-Sleep -Seconds 1
    }
}
Write-Host "Done: https://github.com/$Repo/issues"
