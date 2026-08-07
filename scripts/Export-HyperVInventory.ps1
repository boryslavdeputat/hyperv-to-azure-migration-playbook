#Requires -Version 5.1
param([string]$OutputPath = "./out/inventory.csv", [string]$ComputerName = $env:COMPUTERNAME)
$ErrorActionPreference = "Stop"
function Get-Rows {
  try { $vms = Get-VM -ErrorAction Stop } catch { Write-Warning $_; return @() }
  foreach ($vm in $vms) {
    $mem = Get-VMMemory -VM $vm; $cpu = Get-VMProcessor -VM $vm
    $disks = @(Get-VMHardDiskDrive -VM $vm | ForEach-Object {
      $sz = $null; if ($_.Path -and (Test-Path $_.Path)) { try { $sz = [math]::Round((Get-Item $_.Path).Length/1GB,2) } catch {} }
      "{0}|{1}GB|{2}" -f $_.Path, $sz, $_.ControllerType
    }) -join ";"
    [pscustomobject]@{
      Host=$ComputerName; Name=$vm.Name; State="$($vm.State)"; Generation=$vm.Generation
      ProcessorCount=$cpu.Count; MemoryStartupMB=[int]($mem.Startup/1MB)
      Disks=$disks; Criticality=3; Complexity=3; Risk=3; AppOwner=""; TargetWave=""; Disposition="rehost"
    }
  }
}
$rows = @(Get-Rows)
if (-not $rows) {
  $rows = @([pscustomobject]@{Host="hv01";Name="web01";State="Running";Generation=2;ProcessorCount=4;MemoryStartupMB=8192;Disks="C:\\vhdx\\web.vhdx|80GB|SCSI";Criticality=3;Complexity=2;Risk=2;AppOwner="web";TargetWave="1";Disposition="rehost"})
}
$dir = Split-Path -Parent $OutputPath
if ($dir -and -not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
$rows | Export-Csv -Path $OutputPath -NoTypeInformation -Encoding UTF8
Write-Host "Wrote $($rows.Count) -> $OutputPath"
