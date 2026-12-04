function Get-TechCrunchNewsFeed {
   <#
   .SYNOPSIS
   Retrieves the latest news feed from TechCrunch.
   .DESCRIPTION
   This function fetches the RSS feed from TechCrunch and displays the latest news items.
   .COMPONENT
    RSS News Feed
   .FUNCTIONALITY
    Retrieves the latest news feed from TechCrunch and displays the title, publication date, and link for each news item in the terminal.
   .NOTES
   Developed by: ITNinja01
   Date: 12-03-2026
   Version: 1.0
    #>
   
    Write-Host 'Retrieving the latest news feed from TechCrunch...' -ForegroundColor Blue

    $NewsSource = Invoke-RestMethod -Uri 'https://www.techcrunch.com/feed/'

    $NewsSource | Sort-Object { [datetime]$_.pubDate } | Select-Object title, pubDate, Link | Format-List
}