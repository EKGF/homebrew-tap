# EKGF Homebrew tap

[![Test](https://github.com/EKGF/homebrew-tap/actions/workflows/test.yml/badge.svg)](https://github.com/EKGF/homebrew-tap/actions/workflows/test.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

Homebrew formulae for tools of the [Enterprise Knowledge Graph Forum](https://github.com/EKGF).
They install prebuilt executables for macOS on Apple silicon and Linux on x86-64 and ARM64.

| Tool | Install |
| --- | --- |
| [GraphArch](https://ekgf.github.io/grapharch/): documentation websites, specifications and PDFs from a knowledge graph | `brew install ekgf/tap/grapharch` |
| [Triplify](https://ekgf.github.io/triplify/): CSV, spreadsheets and Parquet to raw RDF, without mapping | `brew install ekgf/tap/triplify` |
| [graphfmt](https://ekgf.org/graphfmt/): one canonical layout for Turtle and RDF/XML files, for small diffs | `brew install ekgf/tap/graphfmt` |

Upgrade with `brew upgrade ekgf/tap/<tool>`.

## How formulae get here

Each tool's release job renders `<tool>.rb`, with the checksums of its release
archives, and attaches it to the GitHub release. The [Sync formulae](.github/workflows/sync.yml)
workflow looks for a new release of each tool on a schedule. It commits the new formula to
`Formula/` only after all of these checks pass:

1. The formula downloads exactly the archives of that release, and they have the stated checksums.
2. `brew style` passes.
3. `brew install` and `brew test` pass on macOS and on Linux, x86-64 and ARM64. A tool whose
   release build already does this, on the machines that build it, is marked `tested-by-release`
   and is not tested again here.

If a check fails, or GitHub has no machine for it, users keep the previous version and the next
sync tries again. A release can sync immediately with a `repository_dispatch` of type `sync-formulae`.

To add a tool, attach `<tool>.rb` to its releases and add it to the list in
[`sync.yml`](.github/workflows/sync.yml).

## License

This tap and its formula code are MIT licensed. Each tool is licensed separately.
