# AI CLI 설치 및 구독 연결 도우미 (PowerShell)
# Windows PowerShell 5.1 / PowerShell 7 모두 호환.
# 실행은 setup_ai_cli.bat 더블클릭(실행정책 우회 + 콘솔 UTF-8)을 권장합니다.

$ErrorActionPreference = 'Continue'
try { [Console]::OutputEncoding = [System.Text.Encoding]::UTF8 } catch {}

function Test-Have([string]$name) {
    return [bool](Get-Command $name -ErrorAction SilentlyContinue)
}

function Update-PathFromRegistry {
    $machine = [Environment]::GetEnvironmentVariable('Path', 'Machine')
    $user = [Environment]::GetEnvironmentVariable('Path', 'User')
    if ($machine -or $user) { $env:Path = "$machine;$user" }
    if (Test-Have 'npm') {
        try {
            $prefix = (& npm prefix -g 2>$null)
            if ($prefix) { $env:Path = "$prefix;$env:Path" }
        } catch {}
    }
}

function Install-NodeFromMsi {
    Write-Host '   nodejs.org에서 최신 LTS를 받아 설치합니다 ...'
    $index = Invoke-RestMethod -UseBasicParsing -Uri 'https://nodejs.org/dist/index.json'
    $lts = $index | Where-Object { $_.lts } | Select-Object -First 1
    if (-not $lts) { throw 'LTS 버전을 찾지 못했습니다.' }
    $ver = $lts.version
    $arch = if ([Environment]::Is64BitOperatingSystem) { 'x64' } else { 'x86' }
    $url = "https://nodejs.org/dist/$ver/node-$ver-$arch.msi"
    $dst = Join-Path $env:TEMP "node-$ver-$arch.msi"
    Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $dst
    Start-Process 'msiexec.exe' -ArgumentList "/i `"$dst`" /qn /norestart" -Wait
}

function Install-Node {
    if (Test-Have 'npm') { Write-Host '   npm: 이미 설치됨'; return }
    Write-Host '   npm을 찾지 못했습니다. Node.js LTS 설치를 시도합니다 ...'
    if (Test-Have 'winget') {
        try {
            Start-Process 'winget' -ArgumentList 'install','--id','OpenJS.NodeJS.LTS','--accept-package-agreements','--accept-source-agreements','--silent' -Wait
        } catch { Write-Host "   winget 설치 중 오류: $($_.Exception.Message)" }
        Update-PathFromRegistry
    }
    if (-not (Test-Have 'npm')) {
        try { Install-NodeFromMsi } catch { Write-Host "   Node 자동 다운로드 실패: $($_.Exception.Message)" }
        Update-PathFromRegistry
    }
}

function Install-Cli([string]$cmd, [string]$pkg, [string]$label) {
    if (Test-Have $cmd) { Write-Host "   ${label}: 이미 설치됨"; return }
    if (-not (Test-Have 'npm')) { Write-Host "   npm이 없어 ${label} 설치를 건너뜁니다."; return }
    Write-Host "   ${label} 전역 설치 중: $pkg"
    try { & npm install -g $pkg 2>&1 | Out-Null } catch {}
    Update-PathFromRegistry
    if (-not (Test-Have $cmd)) { Write-Host "   ${label} 설치에 실패했습니다." }
}

function Install-Kordoc {
    if (Test-Have 'kordoc') { Write-Host '   kordoc: 이미 설치됨'; return }
    if (-not (Test-Have 'npm')) { Write-Host '   npm이 없어 kordoc 설치를 건너뜁니다.'; return }
    Write-Host '   kordoc 전역 설치 중: kordoc'
    try { & npm install -g kordoc 2>&1 | Out-Null } catch {}
    Update-PathFromRegistry
    if (-not (Test-Have 'kordoc')) { Write-Host '   kordoc 설치에 실패했습니다.' }
}


function Connect-Codex {
    if (-not (Test-Have 'codex')) { Write-Host '   [건너뜀] Codex CLI가 설치되어 있지 않습니다.'; return }
    Write-Host ''
    Write-Host '   [ChatGPT 구독 연결] 새 창이 열립니다. 그 창의 안내 또는 자동으로 열리는'
    Write-Host '   브라우저에서 본인 ChatGPT 계정으로 로그인하세요.'
    Write-Host '   브라우저가 안 열리면 새 창에 표시되는 링크를 복사해서 여세요.'
    Write-Host '   도움말: https://developers.openai.com/codex/auth'
    Start-Process 'cmd' -ArgumentList '/k','codex login'
}

function Connect-Claude {
    if (-not (Test-Have 'claude')) { Write-Host '   [건너뜀] Claude CLI가 설치되어 있지 않습니다.'; return }
    Write-Host ''
    Write-Host '   [Claude 구독 연결] 새 창이 열립니다. 안내 또는 자동으로 열리는 브라우저에서'
    Write-Host '   본인 Claude 계정으로 로그인하세요. 로그인 화면이 안 보이면 새 창에'
    Write-Host '   /login 을 입력하고 Enter, 끝나면 /exit 를 입력해 닫으면 됩니다.'
    Start-Process 'cmd' -ArgumentList '/k','claude'
}

function Get-Ver([string]$cmd) {
    if (-not (Test-Have $cmd)) { return '미설치' }
    try {
        $v = (& $cmd --version 2>$null | Select-Object -First 1)
        if ($v) { return "$v" }
        return '설치됨'
    } catch { return '설치됨' }
}

# ---------------------------------------------------------------
Write-Host '============================================================'
Write-Host ' AI CLI 설치 및 구독 연결 도우미'
Write-Host '============================================================'
Write-Host ' 보고서 자동화 앱이 사용하는 AI CLI(코덱스/클로드)를 설치하고,'
Write-Host ' 본인 구독 계정으로 로그인(연결)하도록 도와줍니다.'
Write-Host '   - ChatGPT 구독이 있으면 -> 코덱스(Codex) 연결'
Write-Host '   - Claude 구독이 있으면  -> 클로드(Claude) 연결'
Write-Host ' (이 도구는 한 번만 실행하면 됩니다. 보고서 앱과는 별개입니다.)'
Write-Host '============================================================'
Write-Host ''

Write-Host '[1/5] Node.js / npm 확인 및 설치 ...'
Install-Node
Update-PathFromRegistry
if (-not (Test-Have 'npm')) {
    Write-Host ''
    Write-Host '[중단] Node.js / npm 을 설치하지 못했습니다.'
    Write-Host '  - 이 파일을 관리자 권한으로 다시 실행하거나'
    Write-Host '  - https://nodejs.org/en/download 에서 Node.js LTS를 직접 설치한 뒤'
    Write-Host '    다시 실행하세요.'
    exit 1
}

Write-Host '[2/5] Codex CLI 설치 (ChatGPT 구독용) ...'
Install-Cli 'codex' '@openai/codex' 'Codex CLI'
Write-Host '[3/5] Claude Code CLI 설치 (Claude 구독용) ...'
Install-Cli 'claude' '@anthropic-ai/claude-code' 'Claude CLI'
Write-Host '[4/5] kordoc 설치 (HWP/PDF 추출 품질 향상) ...'
Install-Kordoc
Update-PathFromRegistry

Write-Host ''
Write-Host '[5/5] 구독 계정 로그인(연결)'
Write-Host '  연결할 구독을 선택하세요:'
Write-Host '     1) ChatGPT 구독  - Codex 연결'
Write-Host '     2) Claude 구독   - Claude 연결'
Write-Host '     3) 둘 다 연결'
Write-Host '     0) 나중에 (설치만 완료)'
$choice = Read-Host ' 번호 입력 후 Enter'

switch ($choice) {
    '1' { Connect-Codex }
    '2' { Connect-Claude }
    '3' { Connect-Codex; Connect-Claude }
    default { Write-Host '  로그인은 나중에 진행합니다.' }
}

Write-Host ''
Write-Host '============================================================'
Write-Host ' 설치 상태'
Write-Host ('   Node.js : ' + (Get-Ver 'node'))
Write-Host ('   Codex   : ' + (Get-Ver 'codex'))
Write-Host ('   Claude  : ' + (Get-Ver 'claude'))
Write-Host ('   kordoc  : ' + (Get-Ver 'kordoc'))
Write-Host '============================================================'
Write-Host ' 완료되었습니다.'
Write-Host '  - 로그인 창이 열렸다면, 그 창에서 브라우저 인증을 끝까지 완료하세요.'
Write-Host '  - 그런 다음 보고서 앱(start_report_app.bat)을 실행하면'
Write-Host '    로그인된 구독으로 보고서가 생성됩니다.'
Write-Host '============================================================'
