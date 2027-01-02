$ErrorActionPreference = 'Stop'
Install-ChocolateyZipPackage -PackageName 'circuit-spice' `
  -Url64bit 'https://github.com/glime32/circuit-spice/releases/download/v1.1.0/circuit-spice-1.1.0-windows-x86_64.zip' `
  -Checksum64 '6fa38c1a71e0749d4a6f83de796ea043185d509fd7e3c8e1af4f3b88062607a0' -ChecksumType64 'sha256' `
  -UnzipLocation "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
