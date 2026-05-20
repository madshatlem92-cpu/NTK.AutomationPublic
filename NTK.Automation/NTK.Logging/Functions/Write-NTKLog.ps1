function Write-NTKLog {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Message,

        [ValidateSet("Info","Warning","Error")]
        [string]$Level = "Info"
    )

    $logPath = "C:\NTK-Automation\Logs"
    if (-not (Test-Path $logPath)) {
        New-Item -Path $logPath -ItemType Directory | Out-Null
    }

    $entry = [PSCustomObject]@{
        Timestamp = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
        Level     = $Level
        Message   = $Message
    }

    $entry | ConvertTo-Json -Depth 5 | Out-File -Append "$logPath\automation.log"
}