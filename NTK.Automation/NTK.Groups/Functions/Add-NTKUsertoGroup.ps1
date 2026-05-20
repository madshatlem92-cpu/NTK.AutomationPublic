function Add-NTKUserToGroup {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$UserId,

        [Parameter(Mandatory)]
        [string]$GroupId
    )

    Write-NTKLog -Message "Legger bruker $UserId til gruppe $GroupId" -Level Info

    try {
        $body = @{
            "@odata.id" = "https://graph.microsoft.com/v1.0/directoryObjects/$UserId"
        } | ConvertTo-Json

        Invoke-MgGraphRequest `
            -Method POST `
            -Uri "/v1.0/groups/$GroupId/members/`$ref" `
            -Body $body

        Write-NTKLog -Message "Bruker $UserId lagt til gruppe $GroupId" -Level Info
    }
    catch {
        Write-NTKLog -Message "Feil ved Add-NTKUserToGroup: $_" -Level Error
        throw $_
    }
}


