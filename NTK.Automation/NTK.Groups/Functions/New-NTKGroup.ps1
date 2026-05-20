function New-NTKGroup {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$DisplayName,

        [Parameter(Mandatory)]
        [string]$Description
    )

    Write-NTKLog -Message "Starter opprettelse av gruppe: $DisplayName" -Level Info

    try {
        # Graph body for Security Group
        $body = @{
            displayName        = $DisplayName
            description        = $Description
            mailEnabled        = $false
            mailNickname       = $DisplayName.Replace(" ", "")
            securityEnabled    = $true
            groupTypes         = @()
        } | ConvertTo-Json -Depth 5

        # Kall Graph API
        $result = Invoke-MgGraphRequest -Method POST -Uri "/v1.0/groups" -Body $body

        Write-NTKLog -Message "Gruppe opprettet: $DisplayName" -Level Info
        return $result
    }
    catch {
        Write-NTKLog -Message "Feil ved opprettelse av gruppe $($DisplayName): $_" -Level Error
        throw $_
    }
}
