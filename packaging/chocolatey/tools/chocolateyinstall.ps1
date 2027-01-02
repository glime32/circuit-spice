$ErrorActionPreference = 'Stop'
Install-ChocolateyZipPackage -PackageName 'circuit-spice' `
  -Url64bit 'https://github.com/glime32/circuit-spice/releases/download/v1.1.0/circuit-spice-1.1.0-windows-x86_64.zip' `
  -Checksum64 '@WIN_SHA256@' -ChecksumType64 'sha256' `
  -UnzipLocation "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
