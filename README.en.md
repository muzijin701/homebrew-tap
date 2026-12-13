# homebrew-tap

[简体中文](README.md)

Personal [Homebrew](https://brew.sh/) tap by [muzijin701](https://github.com/muzijin701).

## Usage

```sh
brew tap muzijin701/tap
brew install <formula>
```

Update or uninstall an installed formula:

```sh
brew upgrade <formula>
brew uninstall <formula>
```

## Formulae

- [`matlab-shell`](https://github.com/muzijin701/matlab-shell): Interactive terminal MATLAB CLI (`msh` / `matlab-shell`, macOS Apple Silicon & Linux x86_64)
- [`wx-mini-video`](https://github.com/muzijin701/wx-mini-video): WeChat Mini Program media sniffer and downloader TUI (`wxmv` / `wx-mini-video`, macOS universal preview)
- [`wechat-channels-downloader`](https://github.com/muzijin701/wechat-channels-downloader): WeChat Channels video and image post downloader TUI (`wcd` / `wechat-channels-downloader`, macOS & Linux x86_64)
- [`seu-reserve`](https://github.com/muzijin701/seu-lecture-reserve-http): SEU Humanities & Science Literacy Lecture reservation web console (`seu-reserve`, macOS Apple Silicon & Linux x86_64 / ARM64)

## Package updates

Update the formula only after the upstream GitHub Release is public. Use the matching release asset, verify its SHA-256, and keep any upgrade or data-migration notes. Package updates must not remove user data.

GitHub Actions checks upstream stable releases every four hours. Each package is updated independently: the required assets must be available, their SHA-256 hashes must match `SHA256SUMS.txt`, and the repository checks must pass before the bot pushes to `main`. If there is no newer release or a package fails verification, its formula is left unchanged. Manual runs check and report changes without pushing by default.
