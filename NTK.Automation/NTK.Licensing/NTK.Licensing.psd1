@{
    RootModule        = 'NTK.Licensing.psm1'
    ModuleVersion     = '1.0.0'
    GUID              = 'e7f8a9b1-4567-4567-89ab-fedcba654321'
    Author            = 'Mads Hatlem'
    CompanyName       = 'NordTek Solutions'
    Description       = 'Licensing management module for NTK Automation'

    FunctionsToExport = @(
        'Get-NTKLicenseSku',
        'Set-NTKLicense',
        'Remove-NTKLicense'
        'Update-NTKUserLicenses'
    )

    CmdletsToExport   = @()
    VariablesToExport = @()
    AliasesToExport   = @()

    PowerShellVersion = '5.1'
}