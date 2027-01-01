# wad-showcase

This repo releases a web-based UZDoom engine with FreeDoom assets.
Can be used in any GitHub repo to showcase custom Doom levels
and other [Doom mods](https://en.wikipedia.org/wiki/Doom_modding).

![Build](https://github.com/hcc-gameontwerp/wad-showcase/actions/workflows/release-wad-showcase.yml/badge.svg)

The engine is [uzdoom-wasm](https://github.com/abootnet/uzdoom-wasm)
with tiny customizations to work around two limitations in the original implementation:

1. A custom PWAD file can be fetched from the web server.
   Originally, `uzdoom-wasm` only supported PWADs uploaded by the client.
2. The engine can be hosted on GitHub Pages.
   Originally, `uzdoom-wasm` demanded the web server
   to send specific HTTP headers (COOP, COEP),
   which is not supported by GitHub Pages.

## How to deploy manually

- [Download this repo's latest release](https://github.com/hcc-gameontwerp/wad-showcase/releases/latest/download/wad-showcase.zip).
- Unzip it into your web folder.
- Add your own assets (HTML pages, PWAD files) to the same folder.
- Upload the web folder to GitHub Pages (or any other web host).

To let users start the UZDoom engine, provide them with a link to:
```
uzdoom.html?iwad=freedoom2.wad&file=MyCustomLevels.wad
```
Additional query string parameters are documented
[here](https://github.com/abootnet/uzdoom-wasm#parameters).

## How to deploy using GitHub Actions

- [Checkout](https://github.com/actions/checkout) your own repo.
- Create a temporary directory and put your assets there: `cp -r MyAssets/ tmp/`
- Download: `gh release download -R hcc-gameontwerp/wad-showcase -p "*"`
- Unzip: `unzip wad-showcase -d tmp`
- In case you have Markdown assets,
  [run Jekyll](https://github.com/actions/jekyll-build-pages).
- [Upload](https://github.com/actions/upload-pages-artifact) and
  [deploy](https://github.com/actions/deploy-pages) to GitHub Pages.

For a complete example, see
[this workflow](https://github.com/hcc-gameontwerp/maze-hell/blob/main/.github/workflows/gh-pages-uzdoom.yml).

## Credits, license

License is [GPLv3](LICENSE),
compatible with the underlying software.
See [CREDITS.md](CREDITS.md) for details.
