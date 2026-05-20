function Get-NTKLicenseReport {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$SkuId
    )

    Write-NTKLog -Message "Genererer lisens-rapport for SKU $SkuId" -Level Info

    try {
        $users = Get-MgUser -All
        $group = Get-MgGroup -Filter "displayName eq 'Lisens-M365Basic'"
        $licensedUsers = Get-MgGroupMember -GroupId $group.Id

        $report = foreach ($user in $users) {
            $shouldHaveLicense = $licensedUsers.Id -contains $user.Id

            [PSCustomObject]@{
                DisplayName       = $user.DisplayName
                UserPrincipalName = $user.UserPrincipalName
                ShouldHaveLicense = $shouldHaveLicense
                LicenseStatus     = if ($shouldHaveLicense) { "OK" } else { "Missing" }
            }
        }

        Write-NTKLog -Message "Lisens-rapport generert" -Level Info
        return $report
    }
    catch {
        Write-NTKLog -Message "Feil i Get-NTKLicenseReport: $_" -Level Error
        throw $_
    }
}