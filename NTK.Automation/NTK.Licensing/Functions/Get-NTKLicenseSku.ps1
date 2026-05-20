function Get-NTKLicenseSku {
    [CmdletBinding()]
    param()

    Write-NTKLog -Message "Henter tilgjengelige lisens-SKUer" -Level Info

    try {
        $skus = Get-MgSubscribedSku
        Write-NTKLog -Message "Fant $($skus.Count) SKUer" -Level Info
        return $skus
    }
    catch {
        Write-NTKLog -Message "Feil ved henting av SKUer: $_" -Level Error
        throw $_
    }
}