#!/usr/bin/env bash
# brew_check.sh style|install <tool>: check a formula of this checkout with Homebrew.
set -uo pipefail
if (( $# != 2 ))
then
  printf 'usage: %s style|install <tool>\n' "$0" >&2
  exit 2
fi
action=$1
formula="ekgf/tap/$2"
root=$(cd "$(dirname "$0")/.." && pwd) || exit 1
taps="$(brew --repository)/Library/Taps/ekgf" || exit 1
mkdir -p "${taps}" && ln -sfn "${root}" "${taps}/homebrew-tap" || exit 1
brew trust ekgf/tap || exit 1
case "${action}" in
  style) brew style "${formula}" ;;
  install) brew install "${formula}" && brew test "${formula}" ;;
  *)
    printf 'unknown action: %s\n' "${action}" >&2
    exit 2
    ;;
esac
