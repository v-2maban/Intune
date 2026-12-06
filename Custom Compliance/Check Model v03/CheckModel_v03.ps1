# Whitelist of approved manufacturers (supports exact names or wildcards)
$AllowedManufacturers = @(
    "Dell Inc.",
    "LENOVO",
    "HP",
    "Microsoft Corporation"
)

# Whitelist of approved models (supports exact names or wildcards like "Latitude*")
$AllowedModels = @(
    "Latitude*",
    "OptiPlex*",
    "ThinkPad*",
    "HP EliteDesk*",
    "Surface*"
)

$ComputerSystem = Get-CimInstance -ClassName Win32_ComputerSystem
$Manufacturer   = $ComputerSystem.Manufacturer.Trim()
$Model          = $ComputerSystem.Model.Trim()

$IsApprovedManufacturer = [bool]($AllowedManufacturers | Where-Object { $Manufacturer -like $_ })
$IsApprovedModel        = [bool]($AllowedModels | Where-Object { $Model -like $_ })

# Build clear Supported vs. Unsupported status messages
if ($IsApprovedManufacturer) {
    $ManufacturerStatus = "Supported Manufacturer: $Manufacturer"
} else {
    $ManufacturerStatus = "Unsupported Manufacturer: $Manufacturer"
}

if ($IsApprovedModel) {
    $ModelStatus = "Supported Model: $Model"
} else {
    $ModelStatus = "Unsupported Model: $Model"
}

# Single-line JSON output (captured automatically in IntuneManagementExtension.log)
$Output = @{
    IsApprovedManufacturer = $IsApprovedManufacturer
    IsApprovedModel        = $IsApprovedModel
    ManufacturerStatus     = $ManufacturerStatus
    ModelStatus            = $ModelStatus
}

return $Output | ConvertTo-Json -Compress