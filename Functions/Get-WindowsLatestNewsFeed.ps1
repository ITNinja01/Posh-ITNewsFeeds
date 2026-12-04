function Get-WindowsLatestNewsFeed {
   <#
   .SYNOPSIS
   Retrieves the latest news feed from Windows Latest.
   .DESCRIPTION
   This function fetches the RSS feed from Windows Latest and displays the latest news items.
   .COMPONENT
    RSS News Feed
   .FUNCTIONALITY
    Retrieves the latest news feed from Windows Latest and displays the title, publication date, and link for each news item in the terminal.
   .NOTES
   Developed by: ITNinja01
   Date: 12-03-2026
   Version: 1.0
    #>
   
    Write-Host 'Retrieving the latest news feed from Windows Latest...' -ForegroundColor Cyan

    $NewsSource = Invoke-RestMethod -Uri 'https://www.windowslatest.com/feed/'

    $NewsSource | Sort-Object { [datetime]$_.pubDate } | Select-Object title, pubDate, Link | Format-List
}