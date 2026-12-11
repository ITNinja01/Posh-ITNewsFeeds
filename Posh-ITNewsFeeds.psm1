. (Join-Path -Path $PSScriptRoot -ChildPath 'Functions/Get-BleepingComputerNewsFeed.ps1')
. (Join-Path -Path $PSScriptRoot -ChildPath 'Functions/Get-NeoWinNewsFeed.ps1')
. (Join-Path -Path $PSScriptRoot -ChildPath 'Functions/Get-PoshIsFunNewsFeed.ps1')
. (Join-Path -Path $PSScriptRoot -ChildPath 'Functions/Get-TechCrunchNewsFeed.ps1')
. (Join-Path -Path $PSScriptRoot -ChildPath 'Functions/Get-TheVergeNewsFeed.ps1')
. (Join-Path -Path $PSScriptRoot -ChildPath 'Functions/Get-WindowsLatestNewsFeed.ps1')
. (Join-Path -Path $PSScriptRoot -ChildPath 'Functions/Get-TheRegisterNewsFeed.ps1')

Export-ModuleMember -Function @(
    'Get-BleepingComputerNewsFeed'
    'Get-NeoWinNewsFeed'
    'Get-PoshIsFunNewsFeed'
    'Get-TheRegisterNewsFeed'
    'Get-TechCrunchNewsFeed'
    'Get-TheVergeNewsFeed'
    'Get-WindowsLatestNewsFeed'
)
