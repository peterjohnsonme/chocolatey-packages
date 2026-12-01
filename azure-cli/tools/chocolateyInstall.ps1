$ErrorActionPreference = 'Stop';
 
$packageName = 'azure-cli'
 
$packageArgs = @{
    packageName    = $packageName
    url            = 'https://azcliprod.blob.core.windows.net/msi/azure-cli-2.94.0.msi'
    url64          = 'https://azcliprod.blob.core.windows.net/msi/azure-cli-2.94.0-x64.msi'
    fileType       = "msi"
 
    softwareName   = 'Microsoft CLI 2.0 for Azure'
    checksum       = '438a510917292b491b37533b293bfd6f7cf71ac33a2e328c682b87514206b5f4'
    checksumType   = 'sha256'
    checksum64     = '1417a6ee1278ba34ac5b61a8d25c561d30ea50e377077a3c30a00bc7724623e6'
    checksum64Type = 'sha256'
 
    silentArgs     = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
    validExitCodes = @(0, 3010, 1641)
}
 
Install-ChocolateyPackage @packageArgs
