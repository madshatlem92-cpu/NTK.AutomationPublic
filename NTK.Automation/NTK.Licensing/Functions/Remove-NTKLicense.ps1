function Remove-NTKLicense {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$UserId,

        [Parameter(Mandatory)]
        [string]$SkuId
    )

    Write-NTKLog -Message "Fjerner lisens $SkuId fra bruker $UserId" -Level Info

    try {
        $body = @{
            addLicenses = @()
            removeLicenses = @($SkuId)
        }

        Set-MgUserLicense -UserId $UserId -BodyParameter $body

        Write-NTKLog -Message "Lisens $SkuId fjernet fra bruker $UserId" -Level Info
    }
    catch {
        Write-NTKLog -Message "Feil ved fjerning av lisens: $_" -Level Error
        throw $_
    }
}