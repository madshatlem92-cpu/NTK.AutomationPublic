# ============================================================
# MOCK MICROSOFT GRAPH FOR NTK.AUTOMATION TESTING (PS 5.1 SAFE)
# ============================================================

# Remove any loaded Graph modules
Get-Module Microsoft.Graph* | Remove-Module -Force -ErrorAction SilentlyContinue

# Force override of all Graph cmdlets
New-Item -Path Function:\Get-MgUser -Value {
    @(
        [PSCustomObject]@{
            DisplayName        = "Ola Nordmann"
            UserPrincipalName  = "ola@ntk.no"
            Id                 = "U1"
            Department         = "IT"
        },
        [PSCustomObject]@{
            DisplayName        = "Kari Nordmann"
            UserPrincipalName  = "kari@ntk.no"
            Id                 = "U2"
            Department         = "Salg"
        }
    )
} -Force | Out-Null

New-Item -Path Function:\Get-MgDomain -Value {
    @(
        [PSCustomObject]@{
            Id         = "ntk.no"
            IsVerified = $true
            IsDefault  = $true
        },
        [PSCustomObject]@{
            Id         = "ntk.local"
            IsVerified = $false
            IsDefault  = $false
        }
    )
} -Force | Out-Null

New-Item -Path Function:\Get-MgGroup -Value {
    @(
        [PSCustomObject]@{
            DisplayName = "IT-Admins"
            Id          = "G1"
            Description = "IT administratorer"
        },
        [PSCustomObject]@{
            DisplayName = "Salg"
            Id          = "G2"
            Description = "Salgsteam"
        }
    )
} -Force | Out-Null

New-Item -Path Function:\Get-MgSubscribedSku -Value {
    @(
        [PSCustomObject]@{
            SkuPartNumber = "M365_BUSINESS_PREMIUM"
            ConsumedUnits = 12
            PrepaidUnits  = @{ Enabled = 20 }
        }
    )
} -Force | Out-Null

New-Item -Path Function:\Invoke-MgGraphRequest -Value {
    param(
        [string]$Method,
        [string]$Uri,
        [string]$Body
    )

    [PSCustomObject]@{
        Status = "Mocked"
        Method = $Method
        Uri    = $Uri
        Body   = $Body
    }
} -Force | Out-Null

New-Item -Path Function:\Set-MgUserLicense -Value {
    param(
        [string]$UserId,
        [hashtable]$BodyParameter
    )

    [PSCustomObject]@{
        Status      = "Mocked"
        UserId      = $UserId
        Body        = $BodyParameter
        Action      = "SetLicense"
    }
} -Force | Out-Null

New-Item -Path Function:\Get-MgGroupMember -Value {
    param(
        [string]$GroupId
    )

    switch ($GroupId) {
        "G1" { # IT-Admins
            return @(
                [PSCustomObject]@{
                    DisplayName = "Ola Nordmann"
                    Id          = "U1"
                }
            )
        }
        "G2" { # Salg
            return @(
                [PSCustomObject]@{
                    DisplayName = "Kari Nordmann"
                    Id          = "U2"
                }
            )
        }
        default {
            return @()
        }
    }
} -Force | Out-Null
