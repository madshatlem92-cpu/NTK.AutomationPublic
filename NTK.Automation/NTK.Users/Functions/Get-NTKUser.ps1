function Get-NTKUser {
    [CmdletBinding()]
    param(
        [string]$Search
    )

    try {
        if ($Search) {
            return Get-MgUser -Filter "startswith(displayName,'$Search')" -All
        }
        else {
            return Get-MgUser -All
        }
    }
    catch {
        Write-NTKLog -Message "Feil ved henting av brukerdata: $_" -Level Error
        throw $_
    }
}

