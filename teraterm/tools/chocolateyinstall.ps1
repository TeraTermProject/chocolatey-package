$ErrorActionPreference = 'Stop';

$packageName= 'teraterm'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url      = 'https://github.com/TeraTermProject/teraterm/releases/download/v5.7.3/teraterm-5.7.3-x86.exe'
$checksum = 'a06d56fd422a9591e16ebece61110852d91ee47502cf47057652e43122371fee'

# x64
$url64      = 'https://github.com/TeraTermProject/teraterm/releases/download/v5.7.3/teraterm-5.7.3-x64.exe'
$checksum64 = '66b1c0db8dcc9fa937128499922dbc5e84d598ad67bdb66c9b3624a7df38895e'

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
