# Posh-ITNewsFeeds

Posh-ITNewsFeeds is a PowerShell module for checking recent technology and IT
news from the command line. Each command requests a publisher's RSS feed and
displays the available headline, publication date, and link. The module does
not save or cache feed results. It exports seven commands:
`Get-BleepingComputerNewsFeed`, `Get-NeoWinNewsFeed`,
`Get-PoshIsFunNewsFeed`, `Get-TechCrunchNewsFeed`,
`Get-TheRegisterNewsFeed`, `Get-TheVergeNewsFeed`, and
`Get-WindowsLatestNewsFeed`.

## News sources

| Command | Source |
| --- | --- |
| `Get-BleepingComputerNewsFeed` | BleepingComputer |
| `Get-NeoWinNewsFeed` | Neowin |
| `Get-PoshIsFunNewsFeed` | PowerShellIsFun |
| `Get-TechCrunchNewsFeed` | TechCrunch |
| `Get-TheRegisterNewsFeed` | The Register |
| `Get-TheVergeNewsFeed` | The Verge |
| `Get-WindowsLatestNewsFeed` | Windows Latest |

## Import the module

From the repository directory, import the module manifest:

```powershell
Import-Module ./Posh-ITNewsFeeds.psd1
```

Once the module is installed in a directory PowerShell searches for modules,
import it by name:

```powershell
Import-Module Posh-ITNewsFeeds
```

## Usage

Run any feed command to retrieve and display the latest items from that source:

```powershell
Get-BleepingComputerNewsFeed
Get-NeoWinNewsFeed
Get-PoshIsFunNewsFeed
Get-TechCrunchNewsFeed
Get-TheRegisterNewsFeed
Get-TheVergeNewsFeed
Get-WindowsLatestNewsFeed
```

The commands need an internet connection to reach their RSS feeds. They take no
parameters; each invocation fetches the feed from its configured publisher URL.