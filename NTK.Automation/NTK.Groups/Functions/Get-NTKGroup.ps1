function Get-NTKGroup {
    [CmdletBinding()]
    param(
        [string]$Search
    )

    try {
        if ($Search) {
            return Get-MgGroup -Filter "startswith(displayName,'$Search')" -All
        }
        else {
            return Get-MgGroup -All
        }
    }
    catch {
        Write-NTKLog -Message "Feil ved henting av grupper: $_" -Level Error
        throw $_
    }
}