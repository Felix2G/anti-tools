#!/usr/bin/env bash
# Anti-Tools One-Line Cross-Platform Installer for Antigravity 2.0 (macOS / Linux)
# Usage: curl -fsSL https://raw.githubusercontent.com/Felix2G/anti-tools/main/install.sh | bash
set -euo pipefail

detect_lang() {
  local raw="" cand trimmed
  for cand in "${ANTI_TOOLS_LANG:-}" "${LC_ALL:-}" "${LC_MESSAGES:-}" "${LANG:-}"; do
    trimmed="$(printf '%s' "${cand}" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
    if [ -n "${trimmed}" ]; then
      raw="${trimmed}"
      break
    fi
  done
  if [ -z "${raw}" ] && [ "$(uname -s)" = "Darwin" ] && command -v defaults >/dev/null 2>&1; then
    raw="$(defaults read -g AppleLocale 2>/dev/null || true)"
  fi
  raw="$(printf '%s' "${raw}" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//;s/[.@].*$//' | tr '[:upper:]_' '[:lower:]-')"
  case "${raw}" in
    zh-tw|zh-tw-*|zh-hk|zh-hk-*|zh-mo|zh-mo-*|zh-hant|zh-hant-*) printf 'zh-TW' ;;
    zh|zh-*) printf 'zh-CN' ;;
    ja|ja-*) printf 'ja' ;;
    ko|ko-*) printf 'ko' ;;
    *) printf 'en' ;;
  esac
}

AT_LANG="$(detect_lang)"

msg() {
  local key="$1"
  shift
  case "${AT_LANG}:${key}" in
    zh-CN:need_node) printf '❌ 需要 Node.js 20+ 或 Antigravity 内置 agy-node。\n   请先启动一次 Antigravity，或前往安装 Node.js 20+: https://nodejs.org/\n' ;;
    zh-TW:need_node) printf '❌ 需要 Node.js 20+ 或 Antigravity 內建 agy-node。\n   請先啟動一次 Antigravity，或前往安裝 Node.js 20+: https://nodejs.org/\n' ;;
    ja:need_node)    printf '❌ Node.js 20+ または Antigravity 内蔵の agy-node が必要です。\n   先に Antigravity を一度起動するか、Node.js 20+ をインストールしてください: https://nodejs.org/\n' ;;
    ko:need_node)    printf '❌ Node.js 20+ 또는 Antigravity 내장 agy-node가 필요합니다.\n   먼저 Antigravity를 한 번 실행하거나 Node.js 20+를 설치해 주세요: https://nodejs.org/\n' ;;
    *:need_node)     printf '❌ Node.js 20+ or Antigravity built-in agy-node is required.\n   Please launch Antigravity once first, or install Node.js 20+: https://nodejs.org/\n' ;;

    zh-CN:using_agy_node) printf 'ℹ️  正在使用 Antigravity 内置 agy-node: %s\n' "$1" ;;
    zh-TW:using_agy_node) printf 'ℹ️  正在使用 Antigravity 內建 agy-node: %s\n' "$1" ;;
    ja:using_agy_node)    printf 'ℹ️  Antigravity 内蔵の agy-node を使用します: %s\n' "$1" ;;
    ko:using_agy_node)    printf 'ℹ️  Antigravity 내장 agy-node 사용 중: %s\n' "$1" ;;
    *:using_agy_node)     printf 'ℹ️  Using Antigravity built-in agy-node: %s\n' "$1" ;;

    zh-CN:need_curl) printf '❌ 需要 curl 才能下载 Anti-Tools。\n' ;;
    zh-TW:need_curl) printf '❌ 需要 curl 才能下載 Anti-Tools。\n' ;;
    ja:need_curl)    printf '❌ Anti-Tools のダウンロードには curl が必要です。\n' ;;
    ko:need_curl)    printf '❌ Anti-Tools를 다운로드하려면 curl이 필요합니다.\n' ;;
    *:need_curl)     printf '❌ curl is required to download Anti-Tools.\n' ;;

    zh-CN:checking_latest) printf '🔎 正在从 %s 检查 Anti-Tools AGY 2.0 最新发行版...\n' "$1" ;;
    zh-TW:checking_latest) printf '🔎 正在從 %s 檢查 Anti-Tools AGY 2.0 最新發行版...\n' "$1" ;;
    ja:checking_latest)    printf '🔎 %s から Anti-Tools AGY 2.0 の最新リリースを確認中...\n' "$1" ;;
    ko:checking_latest)    printf '🔎 %s에서 Anti-Tools AGY 2.0 최신 릴리스 확인 중...\n' "$1" ;;
    *:checking_latest)     printf '🔎 Checking latest Anti-Tools AGY 2.0 release from %s...\n' "$1" ;;

    zh-CN:no_zip_asset) printf '❌ 未在 %s 的最新 GitHub Release 中找到 anti-tools-agy2-*.zip。\n' "$1" ;;
    zh-TW:no_zip_asset) printf '❌ 未在 %s 的最新 GitHub Release 中找到 anti-tools-agy2-*.zip。\n' "$1" ;;
    ja:no_zip_asset)    printf '❌ %s の最新 GitHub Release に anti-tools-agy2-*.zip が見つかりませんでした。\n' "$1" ;;
    ko:no_zip_asset)    printf '❌ %s의 최신 GitHub Release에서 anti-tools-agy2-*.zip을 찾을 수 없습니다.\n' "$1" ;;
    *:no_zip_asset)     printf '❌ Could not find anti-tools-agy2-*.zip in latest GitHub Release of %s.\n' "$1" ;;

    zh-CN:mode_fresh) printf '🆕 全新安装 -> Anti-Tools v%s\n' "$1" ;;
    zh-TW:mode_fresh) printf '🆕 全新安裝 -> Anti-Tools v%s\n' "$1" ;;
    ja:mode_fresh)    printf '🆕 新規インストール -> Anti-Tools v%s\n' "$1" ;;
    ko:mode_fresh)    printf '🆕 신규 설치 -> Anti-Tools v%s\n' "$1" ;;
    *:mode_fresh)     printf '🆕 Fresh install -> Anti-Tools v%s\n' "$1" ;;

    zh-CN:mode_upgrade) printf '🔄 检测到覆盖升级：已安装 v%s -> 目标 v%s\n' "$1" "$2" ;;
    zh-TW:mode_upgrade) printf '🔄 偵測到覆蓋升級：已安裝 v%s -> 目標 v%s\n' "$1" "$2" ;;
    ja:mode_upgrade)    printf '🔄 アップグレードを検出：現在 v%s -> 対象 v%s\n' "$1" "$2" ;;
    ko:mode_upgrade)    printf '🔄 업그레이드 감지: 설치됨 v%s -> 대상 v%s\n' "$1" "$2" ;;
    *:mode_upgrade)     printf '🔄 Upgrade detected: Installed v%s -> Target v%s\n' "$1" "$2" ;;

    zh-CN:mode_reinstall) printf '🔧 检测到同版覆盖重装：已安装 v%s -> 目标 v%s\n' "$1" "$2" ;;
    zh-TW:mode_reinstall) printf '🔧 偵測到同版覆蓋重裝：已安裝 v%s -> 目標 v%s\n' "$1" "$2" ;;
    ja:mode_reinstall)    printf '🔧 同バージョンの上書き再インストール：現在 v%s -> 対象 v%s\n' "$1" "$2" ;;
    ko:mode_reinstall)    printf '🔧 동일 버전 덮어쓰기 재설치 감지: 설치됨 v%s -> 대상 v%s\n' "$1" "$2" ;;
    *:mode_reinstall)     printf '🔧 Overwrite detected: Installed v%s -> Target v%s\n' "$1" "$2" ;;

    zh-CN:downloading) printf '⬇️  正在下载 %s...\n' "$1" ;;
    zh-TW:downloading) printf '⬇️  正在下載 %s...\n' "$1" ;;
    ja:downloading)    printf '⬇️  %s をダウンロード中...\n' "$1" ;;
    ko:downloading)    printf '⬇️  %s 다운로드 중...\n' "$1" ;;
    *:downloading)     printf '⬇️  Downloading %s...\n' "$1" ;;

    zh-CN:extracting) printf '📦 正在解压安装包...\n' ;;
    zh-TW:extracting) printf '📦 正在解壓安裝包...\n' ;;
    ja:extracting)    printf '📦 パッケージを展開中...\n' ;;
    ko:extracting)    printf '📦 패키지 압축 해제 중...\n' ;;
    *:extracting)     printf '📦 Extracting package...\n' ;;

    zh-CN:need_unzip) printf '❌ 未找到 '\''unzip'\'' 或 '\''python3'\''，无法解压 zip 安装包。\n' ;;
    zh-TW:need_unzip) printf '❌ 未找到 '\''unzip'\'' 或 '\''python3'\''，無法解壓 zip 安裝包。\n' ;;
    ja:need_unzip)    printf '❌ zip アーカイブを展開するための '\''unzip'\'' または '\''python3'\'' が見つかりません。\n' ;;
    ko:need_unzip)    printf '❌ zip 압축 파일을 해제할 '\''unzip'\'' 또는 '\''python3'\''이(가) 없습니다.\n' ;;
    *:need_unzip)     printf '❌ Neither '\''unzip'\'' nor '\''python3'\'' is available to extract zip archive.\n' ;;

    zh-CN:missing_installer) printf '❌ 压缩包中未找到安装脚本: %s\n' "$1" ;;
    zh-TW:missing_installer) printf '❌ 壓縮檔中未找到安裝腳本: %s\n' "$1" ;;
    ja:missing_installer)    printf '❌ アーカイブ内にインストールスクリプトが見つかりません: %s\n' "$1" ;;
    ko:missing_installer)    printf '❌ 압축 파일에서 설치 스크립트를 찾을 수 없습니다: %s\n' "$1" ;;
    *:missing_installer)     printf '❌ Installer script not found inside archive: %s\n' "$1" ;;

    zh-CN:running_installer) printf '🚀 正在运行 Anti-Tools AGY 2.0 安装程序...\n' ;;
    zh-TW:running_installer) printf '🚀 正在執行 Anti-Tools AGY 2.0 安裝程式...\n' ;;
    ja:running_installer)    printf '🚀 Anti-Tools AGY 2.0 インストーラーを実行中...\n' ;;
    ko:running_installer)    printf '🚀 Anti-Tools AGY 2.0 설치 프로그램 실행 중...\n' ;;
    *:running_installer)     printf '🚀 Running Anti-Tools AGY 2.0 installer...\n' ;;
  esac
}

REPO="${ANTI_TOOLS_REPO:-Felix2G/anti-tools}"
REQ_VER="${ANTI_TOOLS_VERSION:-}"

NODE_BIN=""
check_node_bin() {
  local cand="$1"
  [ -n "${cand}" ] && [ -x "${cand}" ] || return 1
  local major
  major="$("${cand}" -p "parseInt(process.versions.node.split('.')[0], 10)" 2>/dev/null || true)"
  if [ -n "${major}" ] && [ "${major}" -ge 20 ] 2>/dev/null; then
    NODE_BIN="${cand}"
    return 0
  fi
  return 1
}

if command -v node >/dev/null 2>&1; then
  check_node_bin "$(command -v node)" || true
fi

if [ -z "${NODE_BIN}" ]; then
  case "$(uname -s)" in
    Darwin)
      AGY_NODE_CAND="${ANTIGRAVITY_USER_DATA_DIR:-$HOME/Library/Application Support/Antigravity}/bin/agy-node"
      ;;
    *)
      AGY_NODE_CAND="${ANTIGRAVITY_USER_DATA_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/Antigravity}/bin/agy-node"
      ;;
  esac
  check_node_bin "${AGY_NODE_CAND}" || true
fi

if [ -z "${NODE_BIN}" ]; then
  msg need_node >&2
  exit 1
fi

case "${NODE_BIN}" in
  *agy-node*)
    msg using_agy_node "${NODE_BIN}"
    ;;
esac

if ! command -v curl >/dev/null 2>&1; then
  msg need_curl >&2
  exit 1
fi

TMP_DIR="$(mktemp -d 2>/dev/null || mktemp -d -t anti-tools-agy2)"
cleanup() { rm -rf "${TMP_DIR}"; }
trap cleanup EXIT

TARGET_VER=""
if [ -n "${REQ_VER}" ]; then
  CLEAN_VER="${REQ_VER#v}"
  TARGET_VER="${CLEAN_VER}"
  ZIP_URL="https://github.com/${REPO}/releases/download/v${CLEAN_VER}/anti-tools-agy2-${CLEAN_VER}.zip"
else
  msg checking_latest "${REPO}"
  REL_META="$(curl -fsSL "https://api.github.com/repos/${REPO}/releases/latest" \
    | "${NODE_BIN}" -e "const d = JSON.parse(require('fs').readFileSync(0,'utf8')); const a = (d.assets||[]).find(x => /^anti-tools-agy2-.*\.zip$/i.test(x.name)); const v = String(d.tag_name||'').replace(/^v/i,'').trim(); process.stdout.write(v + '\n' + (a && a.browser_download_url ? a.browser_download_url : ''));")"
  TARGET_VER="$(printf '%s\n' "${REL_META}" | sed -n '1p')"
  ZIP_URL="$(printf '%s\n' "${REL_META}" | sed -n '2p')"
fi

if [ -z "${ZIP_URL}" ]; then
  msg no_zip_asset "${REPO}" >&2
  exit 1
fi

LOCAL_VER="$("${NODE_BIN}" -e "const fs=require('fs'),p=require('path'),h=process.env.HOME||'';const vf=p.join(h,'.antigravity_tools','runtime','guardian','version');const pm=p.join(h,'.gemini','config','plugins','anti-tools','plugin.json');let v='';try{if(fs.existsSync(vf))v=fs.readFileSync(vf,'utf8').trim();else if(fs.existsSync(pm))v=String(JSON.parse(fs.readFileSync(pm,'utf8')).version||'').trim();}catch{}process.stdout.write(v.replace(/^v/i,''));")"
if [ -z "${LOCAL_VER}" ]; then
  msg mode_fresh "${TARGET_VER}"
elif [ "${LOCAL_VER}" != "${TARGET_VER}" ]; then
  msg mode_upgrade "${LOCAL_VER}" "${TARGET_VER}"
else
  msg mode_reinstall "${LOCAL_VER}" "${TARGET_VER}"
fi

ZIP_PATH="${TMP_DIR}/anti-tools-agy2.zip"
EXTRACT_DIR="${TMP_DIR}/pkg"
mkdir -p "${EXTRACT_DIR}"

msg downloading "${ZIP_URL}"
curl -fL --progress-bar "${ZIP_URL}" -o "${ZIP_PATH}"

msg extracting
if command -v unzip >/dev/null 2>&1; then
  unzip -q "${ZIP_PATH}" -d "${EXTRACT_DIR}"
elif command -v python3 >/dev/null 2>&1; then
  python3 -m zipfile -e "${ZIP_PATH}" "${EXTRACT_DIR}"
else
  msg need_unzip >&2
  exit 1
fi

INSTALLER="${EXTRACT_DIR}/scripts/install-agy2.js"
if [ ! -f "${INSTALLER}" ]; then
  msg missing_installer "${INSTALLER}" >&2
  exit 1
fi

msg running_installer
export ANTI_TOOLS_NODE_BIN="${NODE_BIN}"
export ANTI_TOOLS_LANG="${AT_LANG}"
if [ -t 0 ]; then
  "${NODE_BIN}" "${INSTALLER}" "$@"
else
  "${NODE_BIN}" "${INSTALLER}" -y "$@"
fi
