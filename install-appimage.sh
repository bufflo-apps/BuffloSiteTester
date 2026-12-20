#!/usr/bin/env bash
# BuffloSiteTester AppImage 설치 (sudo 불필요)
#   ~/.local/opt/bufflositetester/BuffloSiteTester.AppImage
#   실행: bufflositetester  (~/.local/bin/bufflositetester)
#
# v3: 빌드 결과물이 ~/.cache/cargo-target 가 아니라
#     /mnt/data/z/.cache/cargo-target 처럼 다른 곳에 있어도 찾습니다.
#     찾는 순서: 인자 경로 -> cargo metadata target_directory ->
#     CARGO_TARGET_DIR -> ~/.cargo/config.toml target-dir ->
#     프로젝트 .cargo/config.toml -> ~/.cache/cargo-target ->
#     src-tauri/target -> build-appimage.log 완성 경로
set -euo pipefail
umask 022
cd "$(dirname "$0")"

APPIMAGE=""
for arg in "$@"; do
  case "$arg" in
    --no-default) ;;
    *) APPIMAGE="$arg" ;;
  esac
done

TARGET_CANDIDATES=()
expand_home_path() {
  case "$1" in
    "~") printf '%s\n' "$HOME" ;;
    "~/"*) printf '%s/%s\n' "$HOME" "${1#~/}" ;;
    '$HOME') printf '%s\n' "$HOME" ;;
    '$HOME/'*) printf '%s/%s\n' "$HOME" "${1#\$HOME/}" ;;
    *) printf '%s\n' "$1" ;;
  esac
}
add_target_candidate() {
  local dir
  [ -n "${1:-}" ] || return 0
  dir="$(expand_home_path "$1")"
  case "$dir" in
    /*) ;;
    *) dir="${2:-$(pwd)}/$dir" ;;
  esac
  local existing
  for existing in "${TARGET_CANDIDATES[@]:-}"; do
    [ "$existing" = "$dir" ] && return 0
  done
  TARGET_CANDIDATES+=("$dir")
}
config_target_dir() {
  [ -f "$1" ] || return 0
  awk '
    /^[[:space:]]*\[[^]]+\]/ {
      section = $0; gsub(/[[:space:]\[\]]/, "", section)
      in_build = (section == "build"); next
    }
    in_build && /^[[:space:]]*target-dir[[:space:]]*=/ {
      if (match($0, /"[^"]*"/) || match($0, /'\''[^'\'']*'\''/)) {
        print substr($0, RSTART + 1, RLENGTH - 2); exit
      }
    }' "$1"
}
collect_target_candidates() {
  TARGET_CANDIDATES=()
  if command -v cargo >/dev/null 2>&1 && [ -f src-tauri/Cargo.toml ]; then
    local meta target_dir=""
    meta="$(cargo metadata --format-version 1 --no-deps --manifest-path src-tauri/Cargo.toml 2>/dev/null || true)"
    if [ -n "$meta" ]; then
      if command -v python3 >/dev/null 2>&1; then
        target_dir="$(printf '%s' "$meta" | python3 -c 'import sys,json; print(json.load(sys.stdin).get("target_directory",""))' 2>/dev/null || true)"
      else
        target_dir="$(printf '%s' "$meta" | grep -o '"target_directory":"[^"]*"' | head -1 | cut -d'"' -f4 || true)"
      fi
      add_target_candidate "${target_dir:-}"
    fi
  fi
  add_target_candidate "${CARGO_TARGET_DIR:-}"
  local cfg value
  for cfg in "$HOME/.cargo/config.toml" "$HOME/.cargo/config"; do
    value="$(config_target_dir "$cfg")"
    [ -n "$value" ] && add_target_candidate "$value" "$HOME"
  done
  for cfg in ".cargo/config.toml" ".cargo/config" "src-tauri/.cargo/config.toml" "src-tauri/.cargo/config"; do
    value="$(config_target_dir "$cfg")"
    [ -n "$value" ] && add_target_candidate "$value" "$(cd "$(dirname "$cfg")/.." && pwd)"
  done
  add_target_candidate "$HOME/.cache/cargo-target"
  add_target_candidate "src-tauri/target"
  add_target_candidate "target"
}
find_appimage() {
  collect_target_candidates
  local dir found
  for dir in "${TARGET_CANDIDATES[@]}"; do
    found="$(ls -t "$dir"/release/bundle/appimage/BuffloSiteTester_*.AppImage 2>/dev/null | head -1 || true)"
    if [ -n "$found" ] && [ -f "$found" ]; then printf '%s\n' "$found"; return 0; fi
  done
  if [ -f build-appimage.log ]; then
    found="$(grep -oE '/[^[:space:]]+/BuffloSiteTester_[^/[:space:]]*\.AppImage' build-appimage.log | tail -1 || true)"
    if [ -n "$found" ] && [ -f "$found" ]; then printf '%s\n' "$found"; return 0; fi
  fi
  return 1
}

if [ -z "$APPIMAGE" ]; then APPIMAGE="$(find_appimage || true)"; fi
if [ -z "$APPIMAGE" ] || [ ! -f "$APPIMAGE" ]; then
  echo "BuffloSiteTester AppImage를 못 찾았어요. 찾아본 곳:"
  collect_target_candidates
  for dir in "${TARGET_CANDIDATES[@]}"; do echo "  $dir/release/bundle/appimage/BuffloSiteTester_*.AppImage"; done
  echo "먼저 ./build-appimage.sh 로 빌드하거나, 경로를 직접 주세요:"
  echo "  ./install-appimage.sh /경로/BuffloSiteTester_0.12.0_amd64.AppImage"
  exit 1
fi

echo "설치할 AppImage: $APPIMAGE"
mkdir -p ~/.local/opt/bufflositetester ~/.local/bin ~/.local/share/applications
cp "$APPIMAGE" ~/.local/opt/bufflositetester/BuffloSiteTester.AppImage
chmod a+rx ~/.local/opt/bufflositetester/BuffloSiteTester.AppImage
cp src-tauri/icons/512x512.png ~/.local/opt/bufflositetester/bufflositetester.png 2>/dev/null || true
chmod a+r ~/.local/opt/bufflositetester/bufflositetester.png 2>/dev/null || true
ln -sf ~/.local/opt/bufflositetester/BuffloSiteTester.AppImage ~/.local/bin/bufflositetester
cat > ~/.local/share/applications/bufflositetester.desktop <<EOF
[Desktop Entry]
Type=Application
Name=BuffloSiteTester
Comment=Website load tester (vendored oha 1.16.0)
Exec=$HOME/.local/opt/bufflositetester/BuffloSiteTester.AppImage
Icon=$HOME/.local/opt/bufflositetester/bufflositetester.png
Terminal=false
Categories=Network;Utility;
StartupWMClass=com.bufflo.bufflositetester
EOF
chmod a+r ~/.local/share/applications/bufflositetester.desktop
echo "설치 완료: bufflositetester"
echo "실행: bufflositetester  (또는 앱 메뉴에서 BuffloSiteTester)"
