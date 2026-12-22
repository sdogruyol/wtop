# Installs the latest wtop, or brings an installed one up to date:
#
#     irm https://raw.githubusercontent.com/sdogruyol/wtop/master/install.ps1 | iex
#
# It puts wtop.exe in %LOCALAPPDATA%\Programs\wtop and that folder on your PATH.
# It needs no administrator rights. These variables change what it does:
#
#   WTOP_VERSION   a version to install in place of the latest, e.g. 0.4.0
#   WTOP_PREFIX    another folder to install to
#   WTOP_FROM      a local folder to take the files from, for testing
#   WTOP_NO_PATH   leave the PATH alone when set
#
# All of it runs in a block of its own: `iex` would otherwise leave its
# variables and preferences in the session of the person who ran it.
& {
    $ErrorActionPreference = 'Stop'
    # Windows PowerShell 5.1 downloads many times slower with its progress bar.
    $ProgressPreference = 'SilentlyContinue'
    # An old .NET does not offer GitHub the TLS 1.2 it asks for.
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    if (-not [Environment]::Is64BitOperatingSystem) { throw 'wtop needs a 64-bit Windows' }

    $releases = 'https://github.com/sdogruyol/wtop/releases'
    $from = if ($env:WTOP_VERSION) { "$releases/download/v$($env:WTOP_VERSION -replace '^v', '')" } else { "$releases/latest/download" }
    $folder = if ($env:WTOP_PREFIX) { [IO.Path]::GetFullPath($env:WTOP_PREFIX) } else { Join-Path $env:LOCALAPPDATA 'Programs\wtop' }
    $exe = Join-Path $folder 'wtop.exe'

    $temp = Join-Path ([IO.Path]::GetTempPath()) "wtop-$([IO.Path]::GetRandomFileName())"
    New-Item -ItemType Directory $temp | Out-Null
    try {
        foreach ($file in 'wtop.exe', 'wtop.exe.sha256') {
            if ($env:WTOP_FROM) {
                Copy-Item -LiteralPath (Join-Path $env:WTOP_FROM $file) -Destination $temp
            } else {
                Invoke-WebRequest "$from/$file" -OutFile (Join-Path $temp $file) -UseBasicParsing
            }
        }
        $new = Join-Path $temp 'wtop.exe'
        $expected = ([IO.File]::ReadAllText("$new.sha256").Trim() -split '\s+')[0]
        $actual = (Get-FileHash -LiteralPath $new -Algorithm SHA256).Hash
        if ($actual -ne $expected) { throw "the download does not match its checksum, so nothing was installed: expected $expected, got $actual" }

        New-Item -ItemType Directory -Force $folder | Out-Null
        try {
            Copy-Item -LiteralPath $new -Destination $exe -Force
        } catch [IO.IOException] {
            throw "$exe cannot be replaced: close wtop and run this again. ($($_.Exception.Message))"
        }
    } finally {
        Remove-Item -LiteralPath $temp -Recurse -Force -ErrorAction SilentlyContinue
    }

    $version = & $exe --version
    if ($LASTEXITCODE -ne 0) { throw "$exe does not start" }

    if (-not $env:WTOP_NO_PATH) {
        # Read and written unexpanded and in its own kind, so that entries such
        # as %USERPROFILE%\bin stay as they are.
        $key = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey('Environment')
        try {
            $path = [string] $key.GetValue('Path', '', 'DoNotExpandEnvironmentNames')
            if (($path -split ';').TrimEnd('\') -notcontains $folder.TrimEnd('\')) {
                $kind = if ($path) { $key.GetValueKind('Path') } else { [Microsoft.Win32.RegistryValueKind]::ExpandString }
                $key.SetValue('Path', ((@($path.TrimEnd(';'), $folder) | Where-Object { $_ }) -join ';'), $kind)
                # Removing a variable that is not there tells the running
                # programs to read the environment again, and does no more.
                [Environment]::SetEnvironmentVariable('WTOP_INSTALLED', $null, 'User')
            }
        } finally {
            $key.Dispose()
        }
        # So that wtop also runs in this window.
        if (($env:Path -split ';').TrimEnd('\') -notcontains $folder.TrimEnd('\')) { $env:Path = "$($env:Path.TrimEnd(';'));$folder" }
    }

    Write-Host "Installed $version in $folder"
    if (-not $env:WTOP_NO_PATH) { Write-Host 'Run it with: wtop' }
}
