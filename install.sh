#!/usr/bin/env bash

# /**
#  * hangle-git 1.0.0
#  * Windows Git Bash에 한글 Git CLI 도구를 설치하는 스크립트
#  * https://www.npmjs.com/package/hangle-git
#  *
#  * 저작권 2026 Annie
#  *
#  * 배포 연도: 2026
#  */

_hangle_git_install()(set -euo pipefail
: "${HOME:?HOME is not set}"
source_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")"&&pwd)"
script_file="$source_dir/hangle-git.sh"
bashrc="$HOME/.bashrc"
start_marker="# >>> hangle-git - by Annie  :: 한글 깃 설정시작 >>>"
end_marker="# <<< hangle-git :: 한글 깃 설정종료 <<<"
legacy_source_line='source "$HOME/.hangle-git/hangle-git.sh" # hangle-git'
login_config=""
for config_file in "$HOME/.bash_profile" "$HOME/.bash_login" "$HOME/.profile";do
if [[ -f $config_file ]];then
login_config="$config_file"
break
fi
done
if [[ -z $login_config ]];then
login_config="$HOME/.bash_profile"
fi
replace_managed_block(){
local config_file="$1"
local temp_file
touch "$config_file"
temp_file="$(mktemp "$config_file.hangle-git.XXXXXX")"
awk -v start="$start_marker" -v end="$end_marker" -v legacy="$legacy_source_line" '
      $0 == start { in_block = 1; next }
      $0 == end { in_block = 0; next }
      in_block || $0 == legacy { next }
      { print }
    ' "$config_file" >"$temp_file"
cat "$temp_file" >"$config_file"
rm -f "$temp_file"
}
replace_managed_block "$bashrc"
{
printf '\n%s\n' "$start_marker"
cat "$script_file"
printf '\n%s\n' "$end_marker"
} >>"$bashrc"
touch "$login_config"
replace_managed_block "$login_config"
if ! grep -Fq '.bashrc' "$login_config";then
cat >>"$login_config" <<'EOF'

# Load interactive Bash settings, including hangle-git.
if [ -f "$HOME/.bashrc" ]; then
  . "$HOME/.bashrc"
fi
EOF
fi)
if [[ ${BASH_SOURCE[0]} != "$0" ]];then
if _hangle_git_install;then
if source "$HOME/.bashrc";then
printf 'hangle-git installed and activated in this terminal.\n'
else
printf 'Installed, but failed to load ~/.bashrc.\n' >&2
unset -f _hangle_git_install
return 1
fi
else
install_status=$?
unset -f _hangle_git_install
return "$install_status"
fi
else
_hangle_git_install||exit $?
printf 'hangle-git installed.\n'
printf 'To activate it in this terminal, run: source ~/.bashrc\n'
printf 'Or run this installer with: source ./install.sh\n'
fi
unset -f _hangle_git_install
