function Get-TheRegisterNewsFeed {
    <#
   .SYNOPSIS
   Retrieves the latest news feed from The Register.
   .DESCRIPTION
   This function fetches the RSS feed from The Register and displays the latest news items.
   .COMPONENT
    RSS News Feed
   .FUNCTIONALITY
    Retrieves the latest news feed from The Register and displays the title, publication date, and link for each news item.
   .PARAMETER Feed
    Specifies the type of news feed to retrieve.
    .EXAMPLE
    Get-TheRegisterNewsFeed -Feed "All"

    Retrieves the latest news feed from The Register and displays the title, publication date, and link for each news item.

    The Valid values for the Feed parameter are:
    All, Security, Cyber Crime, Patches, Research, CSO, On Prem, HPC, Networks, Personal Tech, Systems, Storage, Off Prem, Channel, Edge and IoT, PaaS and IaaS, SaaS, Software, AI and ML, Applications, Databases, DevOps, OSes, Virtualization, Offbeat, BOFH, Bootnotes, Columnists, Geeks Guide, Legal, Science, Site News
    .LINK
    The Register feeds

    https://www.theregister.com/design/page/feeds
    .NOTES
   Developed by: ITNinja01
   Date: 12-11-2026
   Version: 1.0.0
   #>

    [CmdletBinding(DefaultParameterSetName = "All")]
    param (
        [ValidateSet(
            "All", "Security", "Cyber Crime", "Patches", "Research", "CSO",
            "On Prem", "HPC", "Networks", "Personal Tech", "Systems", "Storage",
            "Off Prem", "Channel", "Edge and IoT", "PaaS and IaaS", "SaaS",
            "Software", "AI and ML", "Applications", "Databases", "DevOps",
            "OSes", "Virtualization", "Offbeat", "BOFH", "Bootnotes",
            "Columnists", "Geeks Guide", "Legal", "Science", "Site News"
        )]
        [string]$Feed = "All"
    )

    # Define a hashtable to map feed names to their corresponding RSS feed URLs since are many feeds that are not available in the main RSS feed and need to be accessed via the API. 
    $FeedsHashtable = @{
        'All'            = { "https://www.theregister.com/?lab_viewport=rss" }
        'Security'       = { "https://api.theregister.com/api/v1/article?query=tag:security&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Cyber Crime'    = { "https://api.theregister.com/api/v1/article?query=tag:%22cyber-crime%22&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Patches'        = { "https://api.theregister.com/api/v1/article?query=tag:patches&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Research'       = { "https://api.theregister.com/api/v1/article?query=tag:research&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'CSO'            = { "https://api.theregister.com/api/v1/article?query=tag:cso&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'On Prem'        = { "https://api.theregister.com/api/v1/article?query=tag:on_prem&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'HPC'            = { "https://api.theregister.com/api/v1/article?query=tag:hpc&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Networks'       = { "https://api.theregister.com/api/v1/article?query=tag:networks&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Personal Tech'  = { "https://api.theregister.com/api/v1/article?query=tag:%22personal%20tech%22&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Systems'        = { "https://api.theregister.com/api/v1/article?query=tag:systems&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Storage'        = { "https://api.theregister.com/api/v1/article?query=tag:storage&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Off Prem'       = { "https://api.theregister.com/api/v1/article?query=tag:off_prem&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Channel'        = { "https://api.theregister.com/api/v1/article?query=tag:channel&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Edge and IoT'   = { "https://api.theregister.com/api/v1/article?query=tag:%22edge%20and%20iot%22&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'PaaS and IaaS'  = { "https://api.theregister.com/api/v1/article?query=tag:%22paas%20and%20iaas%22&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'SaaS'           = { "https://api.theregister.com/api/v1/article?query=tag:%22saas%22&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Software'       = { "https://api.theregister.com/api/v1/article?query=tag:software&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'AI and ML'      = { "https://api.theregister.com/api/v1/article?query=tag:%22ai%20and%20ml%22&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Applications'   = { "https://api.theregister.com/api/v1/article?query=tag:applications&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Databases'      = { "https://api.theregister.com/api/v1/article?query=tag:databases&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'DevOps'         = { "https://api.theregister.com/api/v1/article?query=tag:devops&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'OSes'           = { "https://api.theregister.com/api/v1/article?query=tag:oses&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Virtualization' = { "https://api.theregister.com/api/v1/article?query=tag:virtualization&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Offbeat'        = { "https://api.theregister.com/api/v1/article?query=tag:offbeat&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'BOFH'           = { "https://api.theregister.com/api/v1/article?query=tag:bofh&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Bootnotes'      = { "https://api.theregister.com/api/v1/article?query=tag:bootnotes&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Columnists'     = { "https://api.theregister.com/api/v1/article?query=tag:columnists&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Geeks Guide'    = { "https://api.theregister.com/api/v1/article?query=tag:%22geeks%20guide%22&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Legal'          = { "https://api.theregister.com/api/v1/article?query=tag:legal&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Science'        = { "https://api.theregister.com/api/v1/article?query=tag:science&orderBy=published&site_id=2&remapper=rss&limit=25" }
        'Site News'      = { "https://api.theregister.com/api/v1/article?query=tag:%22site%20news%22&orderBy=published&site_id=2&remapper=rss&limit=25" }
    }
  
    #Assign the feed name to the $URI variable
    if ($FeedsHashtable.ContainsKey($Feed)) {
        $URI = [string]$FeedsHashtable[$Feed].Invoke()
    }

    $NewsSource = Invoke-RestMethod -Uri $URI

    Write-Host "Retrieving the latest news feed from The Register for the '$Feed' feed..." -ForegroundColor Yellow

    # We will iterate through each item and display the title, link, and publication date for the 'All' feed. Therefore, we could not use what came from the RSS feed as it was not in a usable format and would not display correctly in the terminal for the rest of the feeds as well.
    $NewsSource | ForEach-Object {
        $Title = $_.title
        if ($Title -is [System.Xml.XmlElement]) {
            $Title = $Title.'#cdata-section'
        }

        [PSCustomObject]@{
            Title   = [string]$Title
            Link    = [string]$_.link
            pubDate = [string]$_.pubDate
        }
    } | Sort-Object {[datetime]$_.pubDate} | Format-List
}