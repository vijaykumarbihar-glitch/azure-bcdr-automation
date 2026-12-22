param(
    [Parameter(Mandatory = $true)][string]$ResourceGroupName,
    [Parameter(Mandatory = $true)][string]$VaultName,
    [int]$LookbackDays = 7
)

$vault = Get-AzRecoveryServicesVault -ResourceGroupName $ResourceGroupName -Name $VaultName
Set-AzRecoveryServicesVaultContext -Vault $vault
Get-AzRecoveryServicesBackupJob -From (Get-Date).AddDays(-$LookbackDays) -WorkloadType AzureVM |
    Select-Object WorkloadName, Operation, Status, StartTime, Duration |
    Sort-Object StartTime -Descending |
    Format-Table -AutoSize