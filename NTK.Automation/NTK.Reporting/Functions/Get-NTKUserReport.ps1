function Get-NTKUserReport {
    [CmdletBinding()]
    param()

    Write-NTKLog -Message "Genererer bruker-rapport" -Level Info

    try {
        $users = Get-MgUser -All

        $report = foreach ($user in $users) {
            [PSCustomObject]@{
                DisplayName       = $user.DisplayName
                UserPrincipalName = $user.UserPrincipalName
                AccountEnabled    = $user.AccountEnabled
                Department        = $user.Department
            }
        }

        Write-NTKLog -Message "Bruker-rapport generert med $($report.Count) brukere" -Level Info
        return $report
    }
    catch {
        Write-NTKLog -Message "Feil i Get-NTKUserReport: $_" -Level Error
        throw $_
    }
}