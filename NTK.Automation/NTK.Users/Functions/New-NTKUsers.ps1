function New-NTKUser {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [String]$DisplayName,
        
        [Parameter(Mandatory)]
        [String]$Alias,

        [Parameter(Mandatory)]
        [String]$Department,

        [String]$Password = "Velkommen123!"
    )

    Write-NTKLog -Message "Starter opprettelsen av bruker: $DisplayName" -Level Info

    try {
        # Henter riktig domene automatisk
        $domain = (Get-MgDomain | Where-Object { $_.IsVerified -eq $true -and $_.IsDefault -eq $true }).Id
        
        # Bygg UPN
        $upn = "$Alias@$domain"

        # Graph body
        $body = @{
            accountEnabled     = $true
            displayName        = $DisplayName
            mailNickname       = $Alias
            userPrincipalName  = $upn
            department         = $Department
            passwordProfile    = @{
                forceChangePasswordNextSignIn = $true
                password = $Password
            }
        } | ConvertTo-Json -Depth 5

        # Kall Graph API
        $result = Invoke-MgGraphRequest -Method POST -Uri "/v1.0/users" -Body $body

        Write-NTKLog -Message "Bruker opprettet: $DisplayName ($upn)" -Level Info
        return $result
    }
    catch { 
        Write-NTKLog -Message "Feil ved opprettelse av bruker $($DisplayName): $_" -Level Error
        throw $_
    }
}

