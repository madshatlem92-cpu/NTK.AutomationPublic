function Update-NTKUserLicenses {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$SkuId
    )

    Write-NTKLog -Message "Starter automatisk lisenshåndtering for SKU $SkuId" -Level Info

    try {
        # 1. Finn lisensgruppen
        $group = Get-MgGroup -Filter "displayName eq 'Lisens-M365Basic'"

        if (-not $group) {
            Write-NTKLog -Message "Fant ikke lisensgruppen 'Lisens-M365Basic'" -Level Error
            return
        }

        # 2. Hent alle brukere i lisensgruppen
        $licensedUsers = Get-MgGroupMember -GroupId $group.Id

        # 3. Hent alle brukere i tenant (eller mock)
        $allUsers = Get-MgUser -All

        foreach ($user in $allUsers) {

            $isInGroup = $licensedUsers.Id -contains $user.Id

            if ($isInGroup) {
                Write-NTKLog -Message "Bruker $($user.DisplayName) skal ha lisens" -Level Info
                Set-NTKLicense -UserId $user.Id -SkuId $SkuId
            }
            else {
                Write-NTKLog -Message "Bruker $($user.DisplayName) skal IKKE ha lisens" -Level Info
                Remove-NTKLicense -UserId $user.Id -SkuId $SkuId
            }
        }

        Write-NTKLog -Message "Automatisk lisenshåndtering fullført" -Level Info
    }
    catch {
        Write-NTKLog -Message "Feil i Update-NTKUserLicenses: $_" -Level Error
        throw $_
    }
}