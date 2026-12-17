param(
    [switch]$Demo,
    [switch]$Install
)

$ErrorActionPreference = 'Stop'
$frontend = Join-Path $PSScriptRoot 'frontend'
$backend = Join-Path $PSScriptRoot 'backend'
$portable = Join-Path (Split-Path $PSScriptRoot -Parent) '.job-hunter-runtime'
$runtime = if (Test-Path "$portable/node/bin/node.exe") {
    $portable
} else {
    Join-Path $PSScriptRoot '.local'
}
New-Item -ItemType Directory -Force "$runtime/data" | Out-Null

$node = if (Test-Path "$runtime/node/bin/node.exe") {
    "$runtime/node/bin/node.exe"
} else {
    (Get-Command node.exe).Source
}
$env:Path = "$(Split-Path $node -Parent);$env:Path"
$npmCli = "$runtime/npm/bin/npm-cli.js"

function Invoke-ProjectNpm {
    if (Test-Path $npmCli) {
        & $node $npmCli @args
    } else {
        & npm.cmd @args
    }
    if ($LASTEXITCODE -ne 0) { throw "npm $args failed." }
}

function Initialize-Project {
    param($Directory, $Dependency)
    Push-Location $Directory
    try {
        if ($Install -or -not (Test-Path $Dependency)) {
            Invoke-ProjectNpm ci --no-audit --no-fund
        }
    } finally {
        Pop-Location
    }
}

Initialize-Project $frontend 'node_modules/vite/bin/vite.js'
Initialize-Project $backend 'node_modules/mongoose/package.json'

if (-not (Test-Path "$frontend/.env.local")) {
    Set-Content -Encoding ascii "$frontend/.env.local" 'VITE_API_URL=http://localhost:8000/api/v1'
}
if (-not (Test-Path "$backend/.env")) {
    $access = [guid]::NewGuid().ToString('N') + [guid]::NewGuid().ToString('N')
    $refresh = [guid]::NewGuid().ToString('N') + [guid]::NewGuid().ToString('N')
    Set-Content -Encoding ascii "$backend/.env" @(
        'PORT=8000'
        'MONGODB_URL=mongodb://127.0.0.1:27017'
        "ACCESS_TOKEN_SECRET=$access"
        'ACCESS_TOKEN_EXPIRY=1d'
        "REFRESH_TOKEN_SECRET=$refresh"
        'REFRESH_TOKEN_EXPIRY=10d'
    )
}

function Test-LocalPort {
    param([int]$Port)
    $client = [System.Net.Sockets.TcpClient]::new()
    try {
        $client.Connect('127.0.0.1', $Port)
        return $true
    } catch [System.Net.Sockets.SocketException] {
        return $false
    } finally {
        $client.Dispose()
    }
}

function Start-LocalProcess {
    param($Executable, $Arguments, $Directory, $Name)
    Start-Process -FilePath $Executable -ArgumentList $Arguments -WorkingDirectory $Directory `
        -WindowStyle Hidden -RedirectStandardOutput "$runtime/$Name.log" `
        -RedirectStandardError "$runtime/$Name-error.log" -PassThru
}

function Wait-ForLocalProcess {
    param($Process, [scriptblock]$IsReady, $Name)
    for ($attempt = 0; $attempt -lt 40; $attempt++) {
        if ($Process.HasExited) { break }
        if (& $IsReady) { return }
        Start-Sleep -Milliseconds 250
    }
    throw "$Name failed to start. See $runtime/$Name.log and $runtime/$Name-error.log."
}

function Test-LocalHttp {
    param($Url, $Expected)
    try {
        $response = Invoke-WebRequest -UseBasicParsing -Uri $Url -TimeoutSec 2
        return $response.Content.Contains($Expected)
    } catch {
        return $false
    }
}

if (-not (Test-LocalPort 27017)) {
    $mongod = if (Test-Path "$runtime/mongo/mongod.exe") {
        "$runtime/mongo/mongod.exe"
    } else {
        (Get-Command mongod.exe).Source
    }
    $db = Start-LocalProcess $mongod ('--dbpath "{0}/data" --bind_ip 127.0.0.1 --port 27017' -f $runtime) $PSScriptRoot 'mongo'
    Wait-ForLocalProcess $db { Test-LocalPort 27017 } 'mongo'
}

if ($Demo) {
    Push-Location $backend
    try {
        Invoke-ProjectNpm run seed:demo
    } finally {
        Pop-Location
    }
}

$checkApi = { Test-LocalHttp 'http://127.0.0.1:8000/api/v1/ping' 'API is healthy!' }
if (-not (& $checkApi)) {
    $api = Start-LocalProcess $node '-r dotenv/config src/index.js' $backend 'backend'
    Wait-ForLocalProcess $api $checkApi 'backend'
}

$checkFrontend = { Test-LocalHttp 'http://localhost:5173/' 'JobHunter' }
if (-not (& $checkFrontend)) {
    $ui = Start-LocalProcess $node 'node_modules/vite/bin/vite.js --host localhost --port 5173 --strictPort' $frontend 'frontend'
    Wait-ForLocalProcess $ui $checkFrontend 'frontend'
}

Write-Host 'JobHunter is running at http://localhost:5173/'
