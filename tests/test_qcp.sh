#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd "$(dirname "$0")/.." && pwd)
qcp_bin="$repo_root/bin/qcp"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

sample_repo="$tmpdir/sample-repo"
out_dir="$tmpdir/out"

mkdir -p "$sample_repo"
cd "$sample_repo"

git init -b main >/dev/null
git config user.name 'QCP Test'
git config user.email 'qcp@example.com'
printf 'main\n' > tracked.txt
mkdir -p nested
printf 'from main\n' > nested/file.txt
git add tracked.txt nested/file.txt
git commit -m 'initial commit' >/dev/null

git checkout -b feature >/dev/null
printf 'feature-only\n' > feature.txt
printf 'feature branch\n' > tracked.txt
git add tracked.txt feature.txt
git commit -m 'feature commit' >/dev/null

copy_cmd=$(QCP_DEST_DIR="$out_dir" "$qcp_bin")
[[ "$copy_cmd" == cd\ * ]]
copy_path=$(QCP_DEST_DIR="$out_dir" "$qcp_bin" --print-path)
copy_name=$(basename "$copy_path")

[[ "$copy_name" =~ ^sample-repo-[[:xdigit:]]{8}$ ]]
[[ -d "$copy_path" ]]
[[ -d "$copy_path/.git" ]]
[[ "$(git -C "$copy_path" rev-parse --is-inside-work-tree)" == 'true' ]]
[[ "$(git -C "$copy_path" rev-parse --git-common-dir)" == '.git' ]]
[[ "$(git -C "$copy_path" rev-parse --abbrev-ref HEAD)" == 'main' ]]
[[ -z "$(git -C "$copy_path" remote)" ]]
[[ -f "$copy_path/tracked.txt" ]]
[[ "$(cat "$copy_path/tracked.txt")" == 'main' ]]
[[ -f "$copy_path/nested/file.txt" ]]
[[ ! -e "$copy_path/feature.txt" ]]

feature_copy_path=$(QCP_DEST_DIR="$out_dir" "$qcp_bin" --branch feature --print-path)
feature_copy_name=$(basename "$feature_copy_path")

[[ "$feature_copy_name" =~ ^sample-repo-[[:xdigit:]]{8}$ ]]
[[ "$feature_copy_path" != "$copy_path" ]]
[[ -d "$feature_copy_path/.git" ]]
[[ "$(git -C "$feature_copy_path" rev-parse --is-inside-work-tree)" == 'true' ]]
[[ "$(git -C "$feature_copy_path" rev-parse --git-common-dir)" == '.git' ]]
[[ "$(git -C "$feature_copy_path" rev-parse --abbrev-ref HEAD)" == 'feature' ]]
[[ -z "$(git -C "$feature_copy_path" remote)" ]]
[[ -f "$feature_copy_path/tracked.txt" ]]
[[ "$(cat "$feature_copy_path/tracked.txt")" == 'feature branch' ]]
[[ -f "$feature_copy_path/feature.txt" ]]

echo 'qcp test passed'
