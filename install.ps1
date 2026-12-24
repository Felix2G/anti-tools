# Anti-Tools One-Line Installer for Antigravity 2.0 (Windows PowerShell)
# Usage: irm https://raw.githubusercontent.com/Felix2G/anti-tools/main/install.ps1 | iex
$ErrorActionPreference = 'Stop'

try {
    [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
    $OutputEncoding = [System.Text.UTF8Encoding]::new($false)
} catch {}

function Resolve-AtInstallerLocale {
    $candidates = @($env:ANTI_TOOLS_LANG, $env:LC_ALL, $env:LC_MESSAGES, $env:LANG)
    $raw = ''
    foreach ($c in $candidates) {
        if ($c -and $c.Trim()) {
            $raw = $c.Trim()
            break
        }
    }
    if (-not $raw) {
        try { $raw = [System.Globalization.CultureInfo]::CurrentUICulture.Name } catch { $raw = '' }
    }
    $clean = (($raw -split '[.@]')[0]).Replace('_', '-').ToLowerInvariant()
    if ($clean -match '^zh-(tw|hk|mo|hant)(-|$)') { return 'zh-TW' }
    if ($clean -match '^zh(-|$)') { return 'zh-CN' }
    if ($clean -match '^ja(-|$)') { return 'ja' }
    if ($clean -match '^ko(-|$)') { return 'ko' }
    return 'en'
}

$atI18nJson = @'
{
  "zh-CN": {
    "needNode": "\u9700\u8981 Node.js 20+ \u6216 Antigravity \u5185\u7f6e agy-node\u3002\u8bf7\u5148\u542f\u52a8\u4e00\u6b21 Antigravity\uff0c\u6216\u524d\u5f80 https://nodejs.org/ \u5b89\u88c5 Node.js 20+\u3002",
    "usingAgyNode": "\u6b63\u5728\u4f7f\u7528 Antigravity \u5185\u7f6e agy-node ({0}): {1}",
    "checkingLatest": "\u6b63\u5728\u4ece {0} \u68c0\u67e5 Anti-Tools AGY 2.0 \u6700\u65b0\u53d1\u884c\u7248...",
    "noZipAsset": "\u672a\u5728 {0} \u7684\u6700\u65b0 GitHub Release \u4e2d\u627e\u5230 anti-tools-agy2-*.zip\u3002",
    "modeFresh": "\u6a21\u5f0f\uff1a\u5168\u65b0\u5b89\u88c5 -> Anti-Tools v{0}",
    "modeUpgrade": "\u6a21\u5f0f\uff1a\u8986\u76d6\u5347\u7ea7 -> \u5df2\u5b89\u88c5 v{0} -> \u76ee\u6807 v{1}",
    "modeReinstall": "\u6a21\u5f0f\uff1a\u540c\u7248\u8986\u76d6\u91cd\u88c5 -> \u5df2\u5b89\u88c5 v{0} -> \u76ee\u6807 v{1}",
    "downloading": "\u6b63\u5728\u4e0b\u8f7d {0}...",
    "extracting": "\u6b63\u5728\u89e3\u538b\u5b89\u88c5\u5305...",
    "missingInstaller": "\u538b\u7f29\u5305\u4e2d\u672a\u627e\u5230\u5b89\u88c5\u811a\u672c: {0}",
    "runningInstaller": "\u6b63\u5728\u8fd0\u884c Anti-Tools AGY 2.0 \u5b89\u88c5\u7a0b\u5e8f..."
  },
  "zh-TW": {
    "needNode": "\u9700\u8981 Node.js 20+ \u6216 Antigravity \u5167\u5efa agy-node\u3002\u8acb\u5148\u555f\u52d5\u4e00\u6b21 Antigravity\uff0c\u6216\u524d\u5f80 https://nodejs.org/ \u5b89\u88dd Node.js 20+\u3002",
    "usingAgyNode": "\u6b63\u5728\u4f7f\u7528 Antigravity \u5167\u5efa agy-node ({0}): {1}",
    "checkingLatest": "\u6b63\u5728\u5f9e {0} \u6aa2\u67e5 Anti-Tools AGY 2.0 \u6700\u65b0\u767c\u884c\u7248...",
    "noZipAsset": "\u672a\u5728 {0} \u7684\u6700\u65b0 GitHub Release \u4e2d\u627e\u5230 anti-tools-agy2-*.zip\u3002",
    "modeFresh": "\u6a21\u5f0f\uff1a\u5168\u65b0\u5b89\u88dd -> Anti-Tools v{0}",
    "modeUpgrade": "\u6a21\u5f0f\uff1a\u8986\u84cb\u5347\u7d1a -> \u5df2\u5b89\u88dd v{0} -> \u76ee\u6a19 v{1}",
    "modeReinstall": "\u6a21\u5f0f\uff1a\u540c\u7248\u8986\u84cb\u91cd\u88dd -> \u5df2\u5b89\u88dd v{0} -> \u76ee\u6a19 v{1}",
    "downloading": "\u6b63\u5728\u4e0b\u8f09 {0}...",
    "extracting": "\u6b63\u5728\u89e3\u58d3\u5b89\u88dd\u5305...",
    "missingInstaller": "\u58d3\u7e2e\u6a94\u4e2d\u672a\u627e\u5230\u5b89\u88dd\u8173\u672c: {0}",
    "runningInstaller": "\u6b63\u5728\u57f7\u884c Anti-Tools AGY 2.0 \u5b89\u88dd\u7a0b\u5f0f..."
  },
  "en": {
    "needNode": "Node.js 20+ or Antigravity built-in agy-node is required. Please launch Antigravity once first, or install Node.js 20+ from https://nodejs.org/",
    "usingAgyNode": "Using Antigravity built-in agy-node ({0}): {1}",
    "checkingLatest": "Checking latest Anti-Tools AGY 2.0 release from {0}...",
    "noZipAsset": "Could not find anti-tools-agy2-*.zip in latest GitHub Release of {0}.",
    "modeFresh": "Mode: Fresh install -> Anti-Tools v{0}",
    "modeUpgrade": "Mode: Upgrade -> Installed v{0} -> Target v{1}",
    "modeReinstall": "Mode: Overwrite/Reinstall -> Installed v{0} -> Target v{1}",
    "downloading": "Downloading {0}...",
    "extracting": "Extracting package...",
    "missingInstaller": "Installer script not found inside archive: {0}",
    "runningInstaller": "Running Anti-Tools AGY 2.0 installer..."
  },
  "ja": {
    "needNode": "Node.js 20+ \u307e\u305f\u306f Antigravity \u5185\u8535\u306e agy-node \u304c\u5fc5\u8981\u3067\u3059\u3002\u5148\u306b Antigravity \u3092\u4e00\u5ea6\u8d77\u52d5\u3059\u308b\u304b\u3001https://nodejs.org/ \u304b\u3089 Node.js 20+ \u3092\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u3057\u3066\u304f\u3060\u3055\u3044\u3002",
    "usingAgyNode": "Antigravity \u5185\u8535\u306e agy-node ({0}) \u3092\u4f7f\u7528\u3057\u307e\u3059: {1}",
    "checkingLatest": "{0} \u304b\u3089 Anti-Tools AGY 2.0 \u306e\u6700\u65b0\u30ea\u30ea\u30fc\u30b9\u3092\u78ba\u8a8d\u4e2d...",
    "noZipAsset": "{0} \u306e\u6700\u65b0 GitHub Release \u306b anti-tools-agy2-*.zip \u304c\u898b\u3064\u304b\u308a\u307e\u305b\u3093\u3067\u3057\u305f\u3002",
    "modeFresh": "\u30e2\u30fc\u30c9: \u65b0\u898f\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb -> Anti-Tools v{0}",
    "modeUpgrade": "\u30e2\u30fc\u30c9: \u30a2\u30c3\u30d7\u30b0\u30ec\u30fc\u30c9 -> \u73fe\u5728 v{0} -> \u5bfe\u8c61 v{1}",
    "modeReinstall": "\u30e2\u30fc\u30c9: \u4e0a\u66f8\u304d\u518d\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb -> \u73fe\u5728 v{0} -> \u5bfe\u8c61 v{1}",
    "downloading": "{0} \u3092\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u4e2d...",
    "extracting": "\u30d1\u30c3\u30b1\u30fc\u30b8\u3092\u5c55\u958b\u4e2d...",
    "missingInstaller": "\u30a2\u30fc\u30ab\u30a4\u30d6\u5185\u306b\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u30b9\u30af\u30ea\u30d7\u30c8\u304c\u898b\u3064\u304b\u308a\u307e\u305b\u3093: {0}",
    "runningInstaller": "Anti-Tools AGY 2.0 \u30a4\u30f3\u30b9\u30c8\u30fc\u30e9\u30fc\u3092\u5b9f\u884c\u4e2d..."
  },
  "ko": {
    "needNode": "Node.js 20+ \ub610\ub294 Antigravity \ub0b4\uc7a5 agy-node\uac00 \ud544\uc694\ud569\ub2c8\ub2e4. \uba3c\uc800 Antigravity\ub97c \ud55c \ubc88 \uc2e4\ud589\ud558\uac70\ub098 https://nodejs.org/ \uc5d0\uc11c Node.js 20+\ub97c \uc124\uce58\ud574 \uc8fc\uc138\uc694.",
    "usingAgyNode": "Antigravity \ub0b4\uc7a5 agy-node ({0}) \uc0ac\uc6a9 \uc911: {1}",
    "checkingLatest": "{0}\uc5d0\uc11c Anti-Tools AGY 2.0 \ucd5c\uc2e0 \ub9b4\ub9ac\uc2a4 \ud655\uc778 \uc911...",
    "noZipAsset": "{0}\uc758 \ucd5c\uc2e0 GitHub Release\uc5d0\uc11c anti-tools-agy2-*.zip\uc744 \ucc3e\uc744 \uc218 \uc5c6\uc2b5\ub2c8\ub2e4.",
    "modeFresh": "\ubaa8\ub4dc: \uc2e0\uaddc \uc124\uce58 -> Anti-Tools v{0}",
    "modeUpgrade": "\ubaa8\ub4dc: \uc5c5\uadf8\ub808\uc774\ub4dc -> \uc124\uce58\ub428 v{0} -> \ub300\uc0c1 v{1}",
    "modeReinstall": "\ubaa8\ub4dc: \ub36e\uc5b4\uc4f0\uae30 \uc7ac\uc124\uce58 -> \uc124\uce58\ub428 v{0} -> \ub300\uc0c1 v{1}",
    "downloading": "{0} \ub2e4\uc6b4\ub85c\ub4dc \uc911...",
    "extracting": "\ud328\ud0a4\uc9c0 \uc555\ucd95 \ud574\uc81c \uc911...",
    "missingInstaller": "\uc555\ucd95 \ud30c\uc77c\uc5d0\uc11c \uc124\uce58 \uc2a4\ud06c\ub9bd\ud2b8\ub97c \ucc3e\uc744 \uc218 \uc5c6\uc2b5\ub2c8\ub2e4: {0}",
    "runningInstaller": "Anti-Tools AGY 2.0 \uc124\uce58 \ud504\ub85c\uadf8\ub7a8 \uc2e4\ud589 \uc911..."
  }
}
'@

$atI18n = $atI18nJson | ConvertFrom-Json
$atLang = Resolve-AtInstallerLocale

function Get-AtInstallerMsg {
    param(
        [string]$Key,
        [object[]]$Values = @()
    )
    $table = $atI18n.$atLang
    if (-not $table) { $table = $atI18n.en }
    $tpl = $table.$Key
    if (-not $tpl) { $tpl = $atI18n.en.$Key }
    if ($Values -and $Values.Count -gt 0) {
        return ($tpl -f $Values)
    }
    return $tpl
}

$repo = if ($env:ANTI_TOOLS_REPO) { $env:ANTI_TOOLS_REPO } else { 'Felix2G/anti-tools' }
$reqVer = $env:ANTI_TOOLS_VERSION

$nodeCandidates = @()
$sysNode = Get-Command node -CommandType Application -ErrorAction SilentlyContinue
if ($sysNode) { $nodeCandidates += $sysNode.Source }
if ($env:ANTIGRAVITY_USER_DATA_DIR) {
    $nodeCandidates += (Join-Path $env:ANTIGRAVITY_USER_DATA_DIR 'bin\agy-node.cmd')
}
$appData = [Environment]::GetFolderPath('ApplicationData')
if ($appData) {
    $nodeCandidates += (Join-Path $appData 'Antigravity\bin\agy-node.cmd')
    $nodeCandidates += (Join-Path $appData 'Antigravity IDE\bin\agy-node.cmd')
}

$nodeRuntime = $null
$nodeVerText = ''
foreach ($cand in $nodeCandidates) {
    if (-not $cand -or -not (Test-Path -LiteralPath $cand)) { continue }
    $verCheck = & $cand -p "process.versions.node" 2>$null
    if ($LASTEXITCODE -eq 0 -and $verCheck) {
        $verStr = "$verCheck".Trim()
        $major = 0
        if ([int]::TryParse(($verStr.Split('.')[0]), [ref]$major) -and $major -ge 20) {
            $nodeRuntime = $cand
            $nodeVerText = "v$verStr"
            break
        }
    }
}

if (-not $nodeRuntime) {
    Write-Error (Get-AtInstallerMsg 'needNode')
    exit 1
}

if ($nodeRuntime -match 'agy-node') {
    Write-Host (Get-AtInstallerMsg 'usingAgyNode' @($nodeVerText, $nodeRuntime)) -ForegroundColor DarkCyan
}

$tmpDir = Join-Path $env:TEMP ("anti-tools-agy2-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tmpDir -Force | Out-Null

try {
    $zipUrl = ''
    $targetVer = ''
    if ($reqVer) {
        $targetVer = $reqVer.TrimStart('v')
        $zipUrl = "https://github.com/$repo/releases/download/v$targetVer/anti-tools-agy2-$targetVer.zip"
    } else {
        Write-Host (Get-AtInstallerMsg 'checkingLatest' @($repo)) -ForegroundColor Cyan
        $release = Invoke-RestMethod -Uri "https://api.github.com/repos/$repo/releases/latest" -Headers @{ 'User-Agent' = 'Anti-Tools-Installer' }
        $targetVer = "$($release.tag_name)".Trim().TrimStart('v')
        $asset = $release.assets | Where-Object { $_.name -match '^anti-tools-agy2-.*\.zip$' } | Select-Object -First 1
        if ($asset) { $zipUrl = $asset.browser_download_url }
    }

    if (-not $zipUrl) {
        throw (Get-AtInstallerMsg 'noZipAsset' @($repo))
    }

    $localVer = ''
    $userHome = [Environment]::GetFolderPath('UserProfile')
    $verFile = Join-Path $userHome '.antigravity_tools\runtime\guardian\version'
    $plugManifest = Join-Path $userHome '.gemini\config\plugins\anti-tools\plugin.json'
    if (Test-Path -LiteralPath $verFile) {
        $localVer = (Get-Content -LiteralPath $verFile -Raw).Trim().TrimStart('v')
    } elseif (Test-Path -LiteralPath $plugManifest) {
        try { $localVer = "$((Get-Content -LiteralPath $plugManifest -Raw | ConvertFrom-Json).version)".Trim().TrimStart('v') } catch {}
    }
    if (-not $localVer) {
        Write-Host (Get-AtInstallerMsg 'modeFresh' @($targetVer)) -ForegroundColor Green
    } elseif ($localVer -ne $targetVer) {
        Write-Host (Get-AtInstallerMsg 'modeUpgrade' @($localVer, $targetVer)) -ForegroundColor Yellow
    } else {
        Write-Host (Get-AtInstallerMsg 'modeReinstall' @($localVer, $targetVer)) -ForegroundColor Yellow
    }

    $zipPath = Join-Path $tmpDir 'anti-tools-agy2.zip'
    $extractDir = Join-Path $tmpDir 'pkg'
    Write-Host (Get-AtInstallerMsg 'downloading' @($zipUrl)) -ForegroundColor Cyan
    Invoke-WebRequest -Uri $zipUrl -OutFile $zipPath -UseBasicParsing

    Write-Host (Get-AtInstallerMsg 'extracting') -ForegroundColor Cyan
    Expand-Archive -Path $zipPath -DestinationPath $extractDir -Force

    $installer = Join-Path $extractDir 'scripts\install-agy2.js'
    if (-not (Test-Path -LiteralPath $installer)) {
        throw (Get-AtInstallerMsg 'missingInstaller' @($installer))
    }

    Write-Host (Get-AtInstallerMsg 'runningInstaller') -ForegroundColor Green
    $installArgs = if ($args.Count -gt 0) { $args } else { @('-y') }
    $prevNodeEnv = $env:ANTI_TOOLS_NODE_BIN
    $prevLangEnv = $env:ANTI_TOOLS_LANG
    $env:ANTI_TOOLS_NODE_BIN = $nodeRuntime
    $env:ANTI_TOOLS_LANG = $atLang
    try {
        & $nodeRuntime $installer @installArgs
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    } finally {
        if ($null -eq $prevNodeEnv) { Remove-Item Env:ANTI_TOOLS_NODE_BIN -ErrorAction SilentlyContinue }
        else { $env:ANTI_TOOLS_NODE_BIN = $prevNodeEnv }
        if ($null -eq $prevLangEnv) { Remove-Item Env:ANTI_TOOLS_LANG -ErrorAction SilentlyContinue }
        else { $env:ANTI_TOOLS_LANG = $prevLangEnv }
    }
} finally {
    Remove-Item -LiteralPath $tmpDir -Recurse -Force -ErrorAction SilentlyContinue
}
