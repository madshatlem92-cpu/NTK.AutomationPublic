function Disable-NTKUser {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$UserId
    )

    Write-NTKLog -Message "Deaktiverer bruker: $UserId" -Level Info

    try {
        $body = @{
            accountEnabled = $false
        } | ConvertTo-Json

        Invoke-MgGraphRequest -Method PATCH -Uri "/v1.0/users/$UserId" -Body $body

        Write-NTKLog -Message "Bruker deaktivert: $UserId" -Level Info
    }
    catch {
        Write-NTKLog -Message "Feil ved deaktivering av bruker $($UserId): $_" -Level Error
        throw $_
    }
}

