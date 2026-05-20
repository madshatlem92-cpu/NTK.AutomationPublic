function Remove-NTKUserFromGroup {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$UserId,

        [Parameter(Mandatory)]
        [string]$GroupId
    )

    Write-NTKLog -Message "Fjerner bruker $UserId fra gruppe $GroupId" -Level Info

    try {
        Invoke-MgGraphRequest `
            -Method DELETE `
            -Uri "/v1.0/groups/$GroupId/members/$UserId/`$ref"

        Write-NTKLog -Message "Bruker $UserId fjernet fra gruppe $GroupId" -Level Info
    }
    catch {
        Write-NTKLog -Message "Feil ved Remove-NTKUserFromGroup: $_" -Level Error
        throw $_
    }
}