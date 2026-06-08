
Param(
[Parameter(Mandatory=$true)]
[ValidateSet("Install", "Register", "Deregister", "Uninstall")]
[String[]]
$Mode
)

# Author: Warren Sherwen
# Verison: 1.0
# Name: New Outlook Regkey Removal

# LogWrite Function.
Function LogWrite{
	Param ([string]$logstring)
	Add-content $Logfile -value $logstring
	write-output $logstring
}

function Get-TimeStamp {
	return "[{0:dd/MM/yy} {0:HH:mm:ss}]" -f (Get-Date)
}

# Defines the log file location.
$Logfile = "$env:windir\Temp\Logs\NewOutlookUpdate.log"
if (!(Test-Path "$env:windir\Temp\Logs\"))
	{
		mkdir $env:windir\Temp\Logs
		LogWrite "$(Get-TimeStamp): New Ooutlook script has started."
		LogWrite "$(Get-TimeStamp): Log directory created."
	}else
	{
		LogWrite "$(Get-TimeStamp): New Outlook script has started."
		LogWrite "$(Get-TimeStamp): Log directory exists."
	}

If ($Mode -eq "Deregister") {

		LogWrite "$(Get-TimeStamp): Removing RegKey."
        Remove-Item -Path "HKLM:\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\OutlookUpdate" -Recurse -Force
        LogWrite "$(Get-TimeStamp): Regkey removed."
		LogWrite "$(Get-TimeStamp): PowerShell exiting."
		Exit
}
