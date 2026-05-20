function Get-NTKReport {
    [CmdletBinding()]
    param()

    Write-NTKLog -Message "Genererer samlet NTK-rapport" -Level Info

    try {
        # Hent delrapporter
        $userReport  = Get-NTKUserReport
        $groupReport = Get-NTKGroupReport

        # Hent SKU-er og velg første
        $skus = Get-NTKLicenseSku
        $skuId = $skus[0].SkuPartNumber

        # Hent lisensrapport for valgt SKU
        $licenseReport = Get-NTKLicenseReport -SkuId $skuId

        # Sett sammen full rapport
        $report = [PSCustomObject]@{
            Timestamp = (Get-Date)
            Users     = $userReport
            Groups    = $groupReport
            Licensing = $licenseReport
            Summary   = [PSCustomObject]@{
                UserCount   = $userReport.Count
                GroupCount  = $groupReport.Count
                LicenseSkus = $skus.Count
            }
        }

        Write-NTKLog -Message "Samlet NTK-rapport generert" -Level Info
        return $report
    }
    catch {
        Write-NTKLog -Message "Feil i Get-NTKReport: $_" -Level Error
        throw $_
    }
}
