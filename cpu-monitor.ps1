$cpu = Get-Counter '\Processor(_Total)\% Processor Time'
$usage = [math]::Round($cpu.CounterSamples.CookedValue,2)

if ($usage -gt 80) {
    Write-Output "High CPU Usage: $usage%"
} else {
    Write-Output "CPU Usage Normal: $usage%"
}
