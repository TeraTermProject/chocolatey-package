$ErrorActionPreference = 'Stop';

$packageName= 'teraterm'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url      = 'https://github.com/TeraTermProject/teraterm/releases/download/v5.7.2/teraterm-5.7.2-x86.exe'
$checksum = 'a0ba83c3f953b83c50185b1ccc563b1ffa817d05bccff983731901b7473d8c89'

# x64
$url64      = 'https://github.com/TeraTermProject/teraterm/releases/download/v5.7.2/teraterm-5.7.2-x64.exe'
$checksum64 = 'aad9d749e5f37221249d9c69905bc49845469082d7123c8557ce7bdc1b6e8ef1'

# ARM64
#   https://docs.chocolatey.org/en-us/create/functions/get-osarchitecturewidth/#notes
#   Detected as 32-bit?

$packageArgs = @{
  packageName   = $packageName
  unzipLocation = $toolsDir
  fileType      = 'EXE'
  url           = $url
  url64         = $url64

  softwareName  = 'Tera Term 5.*'

  checksum       = $checksum
  checksumType   = 'sha256'
  checksum64     = $checksum64
  checksumType64 = 'sha256'

  silentArgs   = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes= @(0)
}

Install-ChocolateyPackage @packageArgs
