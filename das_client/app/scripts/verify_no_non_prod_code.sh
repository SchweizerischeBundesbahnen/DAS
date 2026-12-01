#!/usr/bin/env bash
# Verifies that a compiled prod app does not contain non-prod code, see ../../non_prod/AGENTS.md.
# Usage: verify_no_non_prod_code.sh <app.aab|app.apk|libapp.so>
set -euo pipefail

artifact="${1:?Usage: $0 <app.aab|app.apk|libapp.so>}"
forbidden='package:non_prod/|package:app/non_prod/enabled/|EnabledNonProdModule'
# Seam that is always compiled into the app. Guards against passing vacuously, e.g. when symbols are obfuscated.
expected='package:app/non_prod/non_prod_module.dart'

work_dir="$(mktemp -d)"
trap 'rm -rf "$work_dir"' EXIT

case "$artifact" in
  *.aab | *.apk) unzip -q -o "$artifact" '*libapp.so' -d "$work_dir" ;;
  *) cp "$artifact" "$work_dir/" ;;
esac

libs=()
while IFS= read -r lib; do libs+=("$lib"); done < <(find "$work_dir" -name 'libapp.so')
if [ ${#libs[@]} -eq 0 ]; then
  echo "::error::No libapp.so found in $artifact"
  exit 1
fi

status=0
for lib in "${libs[@]}"; do
  name="${lib#"$work_dir"/}"
  strings "$lib" > "$lib.txt"
  if ! grep -qF "$expected" "$lib.txt"; then
    echo "::error::Cannot verify $name: expected marker '$expected' not found"
    status=1
  elif matches="$(grep -E "$forbidden" "$lib.txt" | sort -u)"; then
    echo "::error::Non-prod code found in $name:"
    echo "$matches"
    status=1
  else
    echo "OK: no non-prod code in $name"
  fi
done
exit $status
