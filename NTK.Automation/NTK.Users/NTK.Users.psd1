@{
    RootModule        = 'NTK.Users.psm1'
    ModuleVersion     = '1.0.0'
    GUID              = 'c2d3e4f5-2345-4567-89ab-abcdef123456'
    Author            = 'Mads Hatlem'
    CompanyName       = 'NordTek Solutions'
    Description       = 'User management module for NTK Automation'

    FunctionsToExport = @(
        'New-NTKUser',
        'Disable-NTKUser',
        'Get-NTKUser'
    )

    CmdletsToExport   = @()
    VariablesToExport = @()
    AliasesToExport   = @()

    PowerShellVersion = '5.1'
}

