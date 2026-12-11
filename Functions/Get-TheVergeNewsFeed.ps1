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
   Date: 12-11-2026
   Version: 1.1.0
    #>
   
    Write-Host 'Retrieving the latest news feed from The Verge...' -ForegroundColor Magenta

    $NewsSource = Invoke-RestMethod -Uri 'https://www.theverge.com/rss/index.xml'

    # We will iterate through each item and display the title, link, and publication date. Could not use what came from the RSS feed as it was not in a usable format and would not display correctly in the terminal.
    $NewsSource | ForEach-Object {
    $Title = $_.title.'#cdata-section'
    $Link = $_.link.href
    $PublishedDate = $_.published
    
    [PSCustomObject]@{
        Title   = [string]$Title
        Link    = [string]$Link
        pubDate = [string]$PublishedDate
    } | Sort-Object {[datetime]$_.pubDate}| Format-List
}
}