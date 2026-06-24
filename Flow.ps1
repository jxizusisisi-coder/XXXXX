# ==========================
# Request Administrator Privileges
# ==========================
$currentUser = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())

if (-not $currentUser.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process powershell.exe `
        -Verb RunAs `
        -ArgumentList "-ExecutionPolicy Bypass -NoProfile -File `"$PSCommandPath`""
    exit
}

# ==========================
# Keyboard Class Parameters
# ==========================
$kbd = "HKLM:\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters"

New-Item -Path $kbd -Force | Out-Null

New-ItemProperty -Path $kbd -Name "WppRecorder_UseTimeStamp" -PropertyType DWord -Value 1 -Force | Out-Null
New-ItemProperty -Path $kbd -Name "ConnectMultiplePorts" -PropertyType DWord -Value 0 -Force | Out-Null
New-ItemProperty -Path $kbd -Name "KeyboardDataQueueSize" -PropertyType DWord -Value 16 -Force | Out-Null
New-ItemProperty -Path $kbd -Name "KeyboardDeviceBaseName" -PropertyType String -Value "KeyboardClass" -Force | Out-Null
New-ItemProperty -Path $kbd -Name "MaximumPortsServiced" -PropertyType DWord -Value 3 -Force | Out-Null
New-ItemProperty -Path $kbd -Name "SendOutputToAllPorts" -PropertyType DWord -Value 1 -Force | Out-Null
New-ItemProperty -Path $kbd -Name "ThreadPriority" -PropertyType DWord -Value 31 -Force | Out-Null

# ==========================
# Mouse Class Parameters
# ==========================
$mouse = "HKLM:\SYSTEM\CurrentControlSet\Services\mouclass\Parameters"

New-Item -Path $mouse -Force | Out-Null

New-ItemProperty -Path $mouse -Name "WppRecorder_UseTimeStamp" -PropertyType DWord -Value 1 -Force | Out-Null
New-ItemProperty -Path $mouse -Name "MouseDataQueueSize" -PropertyType DWord -Value 16 -Force | Out-Null
New-ItemProperty -Path $mouse -Name "MouseUpdateInterval" -PropertyType DWord -Value 1 -Force | Out-Null
New-ItemProperty -Path $mouse -Name "ThreadPriority" -PropertyType DWord -Value 31 -Force | Out-Null

# ==========================
# Priority Control
# ==========================
$priority = "HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl"

New-Item -Path $priority -Force | Out-Null

New-ItemProperty -Path $priority -Name "ConvertibleSlateMode" -PropertyType DWord -Value 0 -Force | Out-Null
New-ItemProperty -Path $priority -Name "Win32PrioritySeparation" -PropertyType DWord -Value 25 -Force | Out-Null
New-ItemProperty -Path $priority -Name "IRQPriority" -PropertyType DWord -Value 1 -Force | Out-Null

Write-Host ""
Write-Host "Registry values have been applied successfully." -ForegroundColor Green