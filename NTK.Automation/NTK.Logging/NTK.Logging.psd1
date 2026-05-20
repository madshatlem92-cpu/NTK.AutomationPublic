@{
    RootModule        = 'NTK.Logging.psm1'
    ModuleVersion     = '1.0.0'
    GUID              = 'b1c1a2d3-1234-4567-89ab-123456789abc'
    Author            = 'Mads Hatlem'
    CompanyName       = 'NordTek Solutions'
    Description       = 'Central logging module for NTK Automation'

    FunctionsToExport = @('Write-NTKLog')
    CmdletsToExport   = @()
    VariablesToExport = @()
    AliasesToExport   = @()

    PowerShellVersion = '5.1'
}