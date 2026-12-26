#!/usr/bin/env bash
# brew_check.sh style|install <tool> [version]: check a formula of this checkout
# with Homebrew. With a version, the formula must be the one of that version.
set -uo pipefail
if (( $# < 2 || $# > 3 ))
then
  printf 'usage: %s style|install <tool> [version]\n' "$0" >&2
  exit 2
fi
action=$1
formula="ekgf/tap/$2"
version=${3:-}
root=$(cd "$(dirname "$0")/.." && pwd) || exit 1
taps="$(brew --repository)/Library/Taps/ekgf" || exit 1
mkdir -p "${taps}" && ln -sfn "${root}" "${taps}/homebrew-tap" || exit 1
brew trust ekgf/tap || exit 1
if [[ -n "${version}" ]] && ! brew info --json=v2 "${formula}" |
  jq -e --arg version "${version}" '.formulae[0].versions.stable == $version' >/dev/null
then
  printf '%s is not version %s\n' "${formula}" "${version}" >&2
  exit 1
fi
case "${action}" in
  style) brew style "${formula}" ;;
  install) brew install "${formula}" && brew test "${formula}" ;;
  *)
    printf 'unknown action: %s\n' "${action}" >&2
    exit 2
    ;;
esac
