@{
    RootModule        = 'NTK.Reporting.psm1'
    ModuleVersion     = '1.0.0'
    GUID              = 'f1a2b3c4-5678-4567-89ab-123456789999'
    Author            = 'Mads Hatlem'
    CompanyName       = 'NordTek Solutions'
    Description       = 'Reporting module for NTK Automation'

    FunctionsToExport = @(
        'Get-NTKUserReport',
        'Get-NTKGroupReport',
        'Get-NTKLicenseReport',
        'Get-NTKReport'
    )

    CmdletsToExport   = @()
    VariablesToExport = @()
    AliasesToExport   = @()

    PowerShellVersion = '5.1'
}