# Pzzaworks Homebrew tap

```bash
brew install --cask pzzaworks/tap/pzzacode
brew install pzzaworks/tap/trodden
brew install pzzaworks/tap/byheart
brew install pzzaworks/tap/unsaid
```

Homebrew may ask once whether to trust a package from here, since it comes from us and not from Homebrew itself. It then stays trusted, and `brew upgrade` keeps it up to date.

| Package | What it does |
| --- | --- |
| [pzzacode](https://github.com/pzzaworks/pzza-code) | Runs coding agents side by side in one grid of terminals (macOS app) |
| [trodden](https://github.com/pzzaworks/trodden) | Finds the wrong paths and commands coding agents repeat, and puts up signs |
| [byheart](https://github.com/pzzaworks/byheart) | Shows which package calls a coding agent wrote from memory |
| [unsaid](https://github.com/pzzaworks/unsaid) | Shows what a coding agent decided and you never said |

On macOS, everything here needs Apple Silicon. The three command line tools also run on Linux.

After a release, `./update.sh <project> <version>` writes its formula or cask from the release's checksums.

Created by [Pzzaworks](https://pzza.works).
