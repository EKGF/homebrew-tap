#!/usr/bin/env bash
# Copy each tool's formula from the <tool>.rb asset of its latest GitHub
# release into Formula/. The tool's own release job renders that formula,
# with the checksums of its release archives, so this tap never computes them.
set -uo pipefail
owner="${TAP_SOURCE_OWNER:-EKGF}"
changed=()
while read -r tool
do
  [[ -z "${tool}" || "${tool}" == \#* ]] && continue
  tag=$(gh release view -R "${owner}/${tool}" --json tagName --jq .tagName) || {
    printf '%s: no release, skipped\n' "${tool}" >&2
    continue
  }
  tmp=$(mktemp -d) || exit 1
  if ! gh release download "${tag}" -R "${owner}/${tool}" -p "${tool}.rb" -D "${tmp}" 2>/dev/null
  then
    printf '%s %s: release has no %s.rb asset, skipped\n' "${tool}" "${tag}" "${tool}" >&2
    rm -rf "${tmp}"
    continue
  fi
  if ! cmp -s "${tmp}/${tool}.rb" "Formula/${tool}.rb"
  then
    cp "${tmp}/${tool}.rb" "Formula/${tool}.rb" || exit 1
    changed+=("${tool} ${tag#v}")
    printf '%s: updated to %s\n' "${tool}" "${tag}"
  else
    printf '%s: %s is current\n' "${tool}" "${tag}"
  fi
  rm -rf "${tmp}"
done <tools.txt
if [[ -n "${GITHUB_OUTPUT:-}" ]]
then
  printf 'changed=%s\n' "$(
    IFS=', '
    echo "${changed[*]}"
  )" >>"${GITHUB_OUTPUT}"
fi
