# NTK.Automation

Kort guide for å kjøre modulen og testene lokalt med mock Microsoft Graph.

## Forutsetninger
- PowerShell 5.1 eller nyere.
- Ingen ekte Microsoft Graph-autentisering nødvendig ved kjøring av de eksisterende testene.
- Bruk `Tests/Mock-Graph.ps1` for å mocke Graph-funksjoner.

## Kjøring fra repo-root
Bytt til repoets rotmappe før du kjører kommandoer:

```powershell
cd "c:\Users\Mads\Documents\Skole\Avslutende porsjekt\NTK.Automation"
```

## Kjør testskriptet
Kjør hele testpakken med én kommando:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Tests\NTK.Automation.Tests.ps1
```

Alternativt i en interaktiv PowerShell:

```powershell
Set-Location 'c:\Users\Mads\Documents\Skole\Avslutende porsjekt\NTK.Automation'
.\Tests\NTK.Automation.Tests.ps1
```

## Kjøre enkeltfunksjoner
Disse kommandoene viser hvordan du kan laste modulene og teste enkelte funksjoner direkte.

### NTK.Users
```powershell
Import-Module .\NTK.Users\NTK.Users.psm1 -Force
. .\Tests\Mock-Graph.ps1
Get-NTKUser
New-NTKUser -DisplayName 'Test Bruker' -Alias 'testbruker' -Department 'IT' -Password 'Password123!'
Disable-NTKUser -UserId 'U1'
```

### NTK.Groups
```powershell
Import-Module .\NTK.Groups\NTK.Groups.psm1 -Force
. .\Tests\Mock-Graph.ps1
Get-NTKGroup
New-NTKGroup -DisplayName 'TestGruppe' -Description 'Mock test gruppe'
Add-NTKUserToGroup -UserId 'U1' -GroupId 'G1'
Remove-NTKUserFromGroup -UserId 'U1' -GroupId 'G1'
```

### NTK.Licensing
```powershell
Import-Module .\NTK.Licensing\NTK.Licensing.psm1 -Force
. .\Tests\Mock-Graph.ps1
Get-NTKLicenseSku
Set-NTKLicense -UserId 'U1' -SkuId 'M365_BUSINESS_PREMIUM'
Remove-NTKLicense -UserId 'U1' -SkuId 'M365_BUSINESS_PREMIUM'
Update-NTKUserLicenses -SkuId 'M365_BUSINESS_PREMIUM'
```

### NTK.Logging
```powershell
Import-Module .\NTK.Logging\NTK.Logging.psm1 -Force
Write-NTKLog -Message 'Test log entry from NTK.Logging' -Level Info
```

### NTK.Reporting
```powershell
Import-Module .\NTK.Reporting\NTK.Reporting.psm1 -Force
. .\Tests\Mock-Graph.ps1
Get-NTKUserReport
Get-NTKGroupReport
Get-NTKLicenseReport -SkuId 'M365_BUSINESS_PREMIUM'
Get-NTKReport
```

## Hva testene gjør
- Importerer `NTK.Automation.psm1` eller de aktuelle modulene.
- Laster `Tests/Mock-Graph.ps1` for å simulere Microsoft Graph-kall.
- Kjører funksjoner og kontrollerer at kallene fungerer mot mock-data.

## Feilsøking
- Sørg for at du kjører fra repo-root.
- Hvis du får `Write-NTKLog`-feil, må du importere `NTK.Logging.psm1` eller bruke `NTK.Automation.psm1`.
- Hvis du får manglende Graph-kommandoer, forsikre deg om at `Tests/Mock-Graph.ps1` er lastet.

## Anbefalt arbeidsflyt
1. Bytt til repo-root.
2. Last mock-miljøet.
3. Importer modulen du vil teste.
4. Kjør funksjonen.

----
For spørsmål eller om du vil ha en automatisk CI-konfigurasjon for testene, si ifra.