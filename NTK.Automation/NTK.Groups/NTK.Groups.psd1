@{
    RootModule        = 'NTK.Groups.psm1'
    ModuleVersion     = '1.0.0'
    GUID              = 'd4e5f6a7-3456-4567-89ab-abcdef987654'
    Author            = 'Mads Hatlem'
    CompanyName       = 'NordTek Solutions'
    Description       = 'Group management module for NTK Automation'

    FunctionsToExport = @(
        'Add-NTKUserToGroup',
        'Remove-NTKUserFromGroup',
        'Get-NTKGroup'
        'New-NTKGroup'
    )

    CmdletsToExport   = @()
    VariablesToExport = @()
    AliasesToExport   = @()

    PowerShellVersion = '5.1'
}

