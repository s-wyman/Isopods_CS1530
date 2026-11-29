<#
.SYNOPSIS
    Loads sample food items into a running backend for demos.

.DESCRIPTION
    Sends sample items to the backend's POST /api/items route. Expiration dates are
    calculated from today, so every run gives one Expired item, two Expiring Soon
    items, and four Fresh items. Items are stored in memory, so restart the backend
    to clear them before running this again.

.PARAMETER ApiUrl
    Base URL of the backend. Defaults to the local server.

.EXAMPLE
    .\demo.ps1
#>

param(
    [string]$ApiUrl = "http://localhost:7070"
)

function Get-DateFromToday([int]$Days) {
    return (Get-Date).AddDays($Days).ToString("yyyy-MM-dd")
}

$items = @(
    @{ name = "Chicken Breast"; foodType = "meat";         storageLocation = "Freezer";      expirationDate = Get-DateFromToday 30 },
    @{ name = "Milk";           foodType = "dairy-eggs";   storageLocation = "Refrigerator"; expirationDate = Get-DateFromToday 2 },
    @{ name = "Bagels";         foodType = "bread-bakery"; storageLocation = "Pantry";       expirationDate = Get-DateFromToday 6 },
    @{ name = "Greek Yogurt";   foodType = "dairy-eggs";   storageLocation = "Refrigerator"; expirationDate = Get-DateFromToday -2 },
    @{ name = "Eggs";           foodType = "dairy-eggs";   storageLocation = "Refrigerator"; expirationDate = Get-DateFromToday 12 },
    @{ name = "Spinach";        foodType = "produce";      storageLocation = "Refrigerator"; expirationDate = Get-DateFromToday 1 },
    @{ name = "Orange Juice";   foodType = "beverages";    storageLocation = "Refrigerator"; expirationDate = Get-DateFromToday 9 }
)

try {
    foreach ($item in $items) {
        Invoke-RestMethod -Method Post -Uri "$ApiUrl/api/items" -ContentType "application/json" -Body ($item | ConvertTo-Json) | Out-Null
    }
    Write-Host "Loaded $($items.Count) demo items into $ApiUrl"
}
catch {
    Write-Error "Could not reach the backend at $ApiUrl. Start it first with .\mvnw.cmd compile exec:java"
    exit 1
}