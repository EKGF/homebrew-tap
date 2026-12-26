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
workflow copies it from the latest release into `Formula/` every hour, after `brew style`
passes. A release can sync immediately with a `repository_dispatch` of type `sync-formulae`.

To add a tool, attach `<tool>.rb` to its releases and add its repository name to [`tools.txt`](tools.txt).

## License

This tap and its formula code are MIT licensed. Each tool is licensed separately.
