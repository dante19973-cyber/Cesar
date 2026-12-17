$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$frameworkCandidates = @(
    (Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319'),
    (Join-Path $env:WINDIR 'Microsoft.NET\Framework\v4.0.30319')
)
$framework = $frameworkCandidates | Where-Object { Test-Path (Join-Path $_ 'csc.exe') } | Select-Object -First 1
if (-not $framework) {
    throw 'Не найден компилятор .NET Framework 4.0 (csc.exe).'
}

$buildDirectory = Join-Path $root 'build\Release'
$stageDirectory = Join-Path $root ('build\nuget-stage-' + [Guid]::NewGuid().ToString('N'))
$assemblyPath = Join-Path $buildDirectory 'CaesarCipher.dll'
$packageId = 'Dante19973.CaesarCipher'
$packageVersion = '1.0.0'
$packagePath = Join-Path $buildDirectory ($packageId + '.' + $packageVersion + '.nupkg')

New-Item -ItemType Directory -Force -Path $buildDirectory | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $stageDirectory 'lib\net40') | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $stageDirectory '_rels') | Out-Null

$compiler = Join-Path $framework 'csc.exe'
$systemAssembly = Join-Path $framework 'System.dll'
& $compiler /nologo /target:library "/out:$assemblyPath" "/reference:$systemAssembly" (Join-Path $root 'CaesarCipher.cs') (Join-Path $root 'Properties\AssemblyInfo.cs')
if ($LASTEXITCODE -ne 0) {
    throw "C# compilation failed with exit code $LASTEXITCODE."
}

$nuspec = @'
<?xml version="1.0" encoding="utf-8"?>
<package xmlns="http://schemas.microsoft.com/packaging/2013/05/nuspec.xsd">
  <metadata>
    <id>Dante19973.CaesarCipher</id>
    <version>1.0.0</version>
    <authors>dante19973-cyber</authors>
    <description>Caesar cipher library for Latin and Ukrainian text.</description>
    <projectUrl>https://github.com/dante19973-cyber/Cesar</projectUrl>
    <repository type="git" url="https://github.com/dante19973-cyber/Cesar" branch="main" />
    <tags>caesar cipher encryption ukrainian latin education</tags>
    <readme>README.md</readme>
  </metadata>
</package>
'@
$utf8WithoutBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText((Join-Path $stageDirectory ($packageId + '.nuspec')), $nuspec, $utf8WithoutBom)
[System.IO.File]::WriteAllText((Join-Path $stageDirectory '[Content_Types].xml'), @'
<?xml version="1.0" encoding="utf-8"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml" />
  <Default Extension="nuspec" ContentType="application/octet" />
  <Default Extension="dll" ContentType="application/octet" />
  <Default Extension="md" ContentType="text/markdown" />
</Types>
'@, $utf8WithoutBom)
[System.IO.File]::WriteAllText((Join-Path $stageDirectory '_rels\.rels'), @'
<?xml version="1.0" encoding="utf-8"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Type="http://schemas.microsoft.com/packaging/2010/07/manifest" Target="/Dante19973.CaesarCipher.nuspec" Id="R0" />
</Relationships>
'@, $utf8WithoutBom)

Copy-Item -LiteralPath (Join-Path $root 'README.md') -Destination (Join-Path $stageDirectory 'README.md')
Copy-Item -LiteralPath $assemblyPath -Destination (Join-Path $stageDirectory 'lib\net40\CaesarCipher.dll')
if (Test-Path -LiteralPath $packagePath) {
    Remove-Item -LiteralPath $packagePath -Force
}

Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory(
    $stageDirectory,
    $packagePath,
    [System.IO.Compression.CompressionLevel]::Optimal,
    $false
)

$archive = [System.IO.Compression.ZipFile]::OpenRead($packagePath)
try {
    $entries = @($archive.Entries | ForEach-Object { $_.FullName })
    foreach ($requiredEntry in @(
        ($packageId + '.nuspec'),
        'README.md',
        'lib/net40/CaesarCipher.dll'
    )) {
        if ($entries -notcontains $requiredEntry) {
            throw "NuGet package is missing required entry: $requiredEntry"
        }
    }
}
finally {
    $archive.Dispose()
}

Write-Output "NuGet package created: $packagePath"
