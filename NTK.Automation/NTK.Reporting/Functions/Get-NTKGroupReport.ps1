function Get-NTKGroupReport {
    [CmdletBinding()]
    param()

    Write-NTKLog -Message "Genererer gruppe-rapport" -Level Info

    try {
        $groups = Get-MgGroup -All

        $report = foreach ($group in $groups) {
            $members = Get-MgGroupMember -GroupId $group.Id

            [PSCustomObject]@{
                GroupName     = $group.DisplayName
                MemberCount   = $members.Count
                Members       = $members.DisplayName -join ", "
            }
        }

        Write-NTKLog -Message "Gruppe-rapport generert med $($report.Count) grupper" -Level Info
        return $report
    }
    catch {
        Write-NTKLog -Message "Feil i Get-NTKGroupReport: $_" -Level Error
        throw $_
    }
}