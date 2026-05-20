@{
    RootModule        = 'NTK.Automation.psm1'
    ModuleVersion     = '1.0.0'
    GUID              = 'b7c1c1b0-9c2e-4b7d-9e3a-1f2d8c9e1234'
    Author            = 'Mads Hatlem'
    CompanyName       = 'NordTek Solutions AS'
    Description       = 'Modulbasert automatiseringsløsning for Microsoft 365 drift.'
    PowerShellVersion = '5.1'

    FunctionsToExport = @(
        'Get-NTKUser',
        'New-NTKUser',
        'Disable-NTKUser',
        'Update-NTKUser',

        'Get-NTKGroup',
        'New-NTKGroup',
        'Add-NTKUserToGroup',
        'Remove-NTKUserFromGroup',

        'Get-NTKLicenseSku',
        'Get-NTKLicenseReport',
        'Set-NTKLicense',
        'Update-NTKUserLicenses',

        'Write-NTKLog',

        'Get-NTKUserReport',
        'Get-NTKGroupReport',
        'Get-NTKLicenseReport',
        'Get-NTKReport'
    )

    PrivateData = @{
        PSData = @{
            Tags = @('Microsoft365','Graph','Automation','PowerShell')
        }
    }
}
