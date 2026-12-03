function Get-TheVergeNewsFeed {
   <#
   .SYNOPSIS
   Retrieves the latest news feed from The Verge.
   .DESCRIPTION
   This function fetches the RSS feed from The Verge and displays the latest news items.
   .COMPONENT
    RSS News Feed
   .FUNCTIONALITY
    Retrieves the latest news feed from The Verge and displays the title, publication date, and link for each news item in the terminal.
   .NOTES
   Developed by: ITNinja01
   Date: 12-03-2026
   Version: 1.0
    #>
   
    Write-Host 'Retrieving the latest news feed from The Verge...' -ForegroundColor Magenta

    $NewsSource = Invoke-RestMethod -Uri 'https://www.theverge.com/rss/index.xml'

    $NewsSource | Sort-Object { [datetime]$_.published } | Select-Object title, published, Link | Format-List
}