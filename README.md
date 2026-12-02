# Homebrew tap for CraftMann

Notarized macOS apps from [CraftMann](https://www.craftmann.app/), installed straight from their GitHub releases.

```sh
brew install --cask craft-mann/tap/capturemann
brew install --cask craft-mann/tap/wisemann
```

Update with `brew upgrade --cask <name>`. Remove with `brew uninstall --cask <name>`; add `--zap` to also remove
the app's settings and caches (your own files are never removed).

## CaptureMann

Screenshots and screen recording with local AI captions, MCP tools and a CLI. Apple Silicon or Intel, macOS 13 or
later. Releases: [craft-mann/capturemann](https://github.com/craft-mann/capturemann/releases). Links the `capturemann`
command line into Homebrew's `bin`.

`--zap` also removes the settings and downloaded speech models. Your capture library (default `~/Movies/CaptureMann`)
is never removed.

## WiseMann

Ask your documents, get cited answers, nothing leaves your Mac. Free and open source. **Apple Silicon only**, macOS 14
or later. Releases: [craft-mann/wisemann](https://github.com/craft-mann/wisemann/releases). Links the `wisemann`
command line into Homebrew's `bin` (`wisemann mcp` starts the MCP server for AI assistants).

The AI models are not part of the app: WiseMann downloads the ones you pick on first run (about 5 GB for the
recommended one).

`--zap` also removes WiseMann's index, history, settings and downloaded models, which live in
`~/Library/Application Support/app.craftmann.wisemann`. Your documents are only ever read by WiseMann and are never
removed.

## Updating a cask

Each cask is in `Casks/<name>.rb`. When a new version is released, change `version` and `sha256` (every release
publishes a `.sha256` file with the value) and commit as `<name> <version>`. `brew livecheck --cask <name>` reports
when a newer release exists, and `brew style --fix Casks/<name>.rb` checks the file.
