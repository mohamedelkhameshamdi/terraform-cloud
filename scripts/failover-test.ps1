# Usage: .\scripts\failover-test.ps1 -Url http://<alb-dns> -Count 30
# Calls the ALB repeatedly and shows which instance answers (load balancing + failover test).
param(
  [Parameter(Mandatory = $true)][string]$Url,
  [int]$Count = 30
)

for ($i = 1; $i -le $Count; $i++) {
  try {
    $r = Invoke-WebRequest -Uri $Url -UseBasicParsing -TimeoutSec 5
    $inst = ([regex]::Match($r.Content, 'Instance: (i-[0-9a-f]+)')).Groups[1].Value
    $az   = ([regex]::Match($r.Content, 'Availability zone: ([a-z0-9-]+)')).Groups[1].Value
    Write-Host ("{0,3}  HTTP {1}  {2}  {3}" -f $i, $r.StatusCode, $inst, $az)
  } catch {
    Write-Host ("{0,3}  ERROR {1}" -f $i, $_.Exception.Message) -ForegroundColor Red
  }
  Start-Sleep -Seconds 2
}
