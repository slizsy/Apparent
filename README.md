<div align="center">

# Apparent

A glass theme for Discord that follows your Appearance settings.

[![Vencord](https://img.shields.io/badge/Vencord-theme-8c7cff?style=flat-square)](https://vencord.dev)
[![License: MIT](https://img.shields.io/badge/license-MIT-3dd68c?style=flat-square)](LICENSE)

<img src="screenshots/crearts-violet.png" alt="Apparent x CreArts" width="100%">

</div>

## Colours

Apparent has no fixed palette. It follows the colour picked in *User Settings → Appearance*, and the whole app changes with it, live.

| Red | Teal | Amber |
| --- | --- | --- |
| <img src="screenshots/crearts-red.png" alt="Red"> | <img src="screenshots/crearts-teal.png" alt="Teal"> | <img src="screenshots/crearts-amber.png" alt="Amber"> |

## Features

- Glass panels over a soft glow or your own wallpaper, drawn inside Discord. Your desktop never shows through.
- Follows Appearance: the glass, glow, buttons, links and mentions all use your colour. Works on Dark, Darker, Onyx and Light.
- Fast: the backdrop is drawn once, and big panels never use a live blur.
- Animations that switch off with Discord's *Reduced Motion* setting.
- Switches to hide the gift, sticker, GIF, apps and help buttons.

## Install

Requires [Vencord](https://vencord.dev). Paste one of these links into *Vencord → Themes → Online Themes*. The theme then keeps itself up to date.

**Apparent x CreArts**: CreArts' floating layout with Apparent's glass.

```
https://cdn.jsdelivr.net/gh/slizsy/Apparent@main/Apparent-CreArts.theme.css
```

**Apparent**: Discord's own layout, made of glass.

```
https://cdn.jsdelivr.net/gh/slizsy/Apparent@main/Apparent.theme.css
```

To install a local file instead, put a `.theme.css` file from this repo into *Vencord → Themes → Open Themes Folder*. [`Apparent.offline.theme.css`](Apparent.offline.theme.css) works without internet.

<img src="screenshots/apparent-violet.png" alt="Apparent" width="100%">

## Settings

All settings are at the top of the theme file, and Discord updates as soon as you save.

| Setting | What it does |
| --- | --- |
| `--apparent-accent` | Accent colour. It follows Appearance by default; set a colour such as `#ff4d6d` to pin it. |
| `--apparent-accent-2` | Second glow colour. |
| `--apparent-wallpaper` | `none` for the glow, or `url(https://…)` for a picture. |
| `--apparent-wallpaper-filter` | `none`, or e.g. `blur(12px)`. |
| `--apparent-shade` | How much the wallpaper is dimmed. |
| `--apparent-glass-panels` / `-chat` / `-cards` / `-floating` | How solid each layer is, from `0%` to `100%`. |
| `--apparent-floating-filter` | Blur behind menus and popouts. Set it to `none` for the fastest setting. |
| `--apparent-font` | Font, e.g. `"Franklin Gothic Medium"`. |
| `--apparent-hide-…-button` | `on` hides that button, `off` shows it. |

## Apparent x CreArts

This version keeps [CreArts](https://github.com/Fractyre/CreArts-Discord)' layout but replaces its fixed palette with Apparent's glass, so it follows Appearance too. It also makes the server column frameless, makes room for Discord's fourth bottom button, and fades servers at the list edges. CreArts' modules load from CreArts' own site, and you can switch each one off at the top of the file.

## Building

The theme is built from the files in `src/`:

```powershell
powershell -ExecutionPolicy Bypass -File build.ps1
```

This writes `dist/apparent.css`, `Apparent.theme.css`, `Apparent.offline.theme.css` and `Apparent-CreArts.theme.css`.

## Credits

- Inspired by [ClearVision](https://github.com/ClearVision/ClearVision-v7).
- The combined version loads [CreArts](https://github.com/Fractyre/CreArts-Discord) by corellan and fractyre (MIT).

## License

[MIT](LICENSE)
