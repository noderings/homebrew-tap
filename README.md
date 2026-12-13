# NodeRings Homebrew tap

[![Update](https://github.com/noderings/homebrew-tap/actions/workflows/update.yml/badge.svg)](https://github.com/noderings/homebrew-tap/actions/workflows/update.yml)
[![License](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](https://github.com/noderings/homebrew-tap/blob/main/LICENSE)

Homebrew formulae for [NodeRings](https://noderings.com), a marketplace for VPS providers.

## nr

`nr` is the NodeRings provider CLI. It registers and manages the agent that connects a provider's hypervisor to the marketplace, while the hypervisor credential stays local.

```bash
brew install noderings/tap/nr
nr version
```

Or add the tap first:

```bash
brew tap noderings/tap
brew install nr
```

The formula installs the prebuilt binary from the [noderings/cli releases](https://github.com/noderings/cli/releases) for macOS and Linux (arm64 and amd64). A scheduled workflow moves it to the newest release.

## Links

- Website: [noderings.com](https://noderings.com)
- Docs: [docs.noderings.com](https://docs.noderings.com)
- CLI docs: [docs.noderings.com/docs/cli](https://docs.noderings.com/docs/cli)
- CLI source: [github.com/noderings/cli](https://github.com/noderings/cli)

## License

The formulae in this repository are under the Apache License 2.0, the same as the CLI.
