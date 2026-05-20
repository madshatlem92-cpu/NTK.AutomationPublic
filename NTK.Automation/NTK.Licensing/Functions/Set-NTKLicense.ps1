function Set-NTKLicense {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$UserId,

        [Parameter(Mandatory)]
        [string]$SkuId
    )

    Write-NTKLog -Message "Tildeler lisens $SkuId til bruker $UserId" -Level Info

    try {
        $body = @{
            addLicenses = @(
                @{
                    skuId = $SkuId
                }
            )
            removeLicenses = @()
        }

        Set-MgUserLicense -UserId $UserId -BodyParameter $body

        Write-NTKLog -Message "Lisens $SkuId tildelt bruker $UserId" -Level Info
    }
    catch {
        Write-NTKLog -Message "Feil ved tildeling av lisens: $_" -Level Error
        throw $_
    }
}