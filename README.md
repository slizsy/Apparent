<div align="center">

# ✦ Apparent

**A glass theme for Discord that follows your Appearance settings.**

Pick a colour in *User Settings → Appearance*, and the glass, the glow and every accent change with it, live.

[![Vencord](https://img.shields.io/badge/Vencord-theme-8c7cff?style=for-the-badge)](https://vencord.dev)
[![License: MIT](https://img.shields.io/badge/license-MIT-3dd68c?style=for-the-badge)](LICENSE)
[![Last commit](https://img.shields.io/github/last-commit/slizsy/Apparent?style=for-the-badge&color=d946ef)](https://github.com/slizsy/Apparent/commits/main)
[![Stars](https://img.shields.io/github/stars/slizsy/Apparent?style=for-the-badge&color=f59e0b)](https://github.com/slizsy/Apparent/stargazers)

<img src="screenshots/crearts-violet.png" alt="Apparent x CreArts in violet" width="100%">

<sub>Screenshots are taken in a real Discord client, with all text and pictures blurred for privacy.</sub>

</div>

---

## 🎨 One theme, every colour

Apparent has no fixed palette. It reads the colour you picked in Discord's own Appearance settings, so switching colours never leaves half the app in the old one.

<table>
  <tr>
    <td><img src="screenshots/crearts-red.png" alt="Red"></td>
    <td><img src="screenshots/crearts-teal.png" alt="Teal"></td>
  </tr>
  <tr>
    <td align="center"><b>Red</b></td>
    <td align="center"><b>Teal</b></td>
  </tr>
  <tr>
    <td><img src="screenshots/crearts-amber.png" alt="Amber"></td>
    <td><img src="screenshots/crearts-violet.png" alt="Violet"></td>
  </tr>
  <tr>
    <td align="center"><b>Amber</b></td>
    <td align="center"><b>Violet</b></td>
  </tr>
</table>

## ✨ Features

- **Glass, not a hole in your window.** Panels are see-through onto a soft glow (or your own wallpaper) drawn *inside* Discord. Your desktop never shows through.
- **Follows Appearance.** The glass tint, glow, buttons, links, mentions and reactions all follow *Appearance → Color*. Dark, Darker, Onyx and Light all work.
- **Smooth.** The backdrop is drawn once, on a single layer. Big panels never use a live blur, so scrolling feels like stock Discord. Only small menus and popouts get a frosted blur, and you can switch that off.
- **Animations.** Server icons spring on hover, servers fade out at the list edges instead of being cut in half, panels rise in, and menus pop. They turn off automatically with Discord's *Reduced Motion* setting.
- **Built to survive updates.** Instead of restyling hundreds of class names, Apparent re-points Discord's own colour variables, so new screens pick up the glass automatically.
- **Declutter.** Switches to hide the gift, sticker, GIF, apps and help buttons.

## 📦 Install

> Requires [Vencord](https://vencord.dev).

There are two versions. Paste the link for the one you want into **Vencord → Themes → Online Themes**, and it will keep itself up to date.

| | Version | Link |
| --- | --- | --- |
| <img src="screenshots/crearts-violet.png" width="180"> | **Apparent x CreArts**<br>CreArts' floating layout, coloured by Apparent's glass | `https://cdn.jsdelivr.net/gh/slizsy/Apparent@main/Apparent-CreArts.theme.css` |
| <img src="screenshots/apparent-violet.png" width="180"> | **Apparent**<br>Discord's own layout, made of glass | `https://cdn.jsdelivr.net/gh/slizsy/Apparent@main/Apparent.theme.css` |

**Prefer a local file?** Download one of the `.theme.css` files from this repo and put it in your themes folder (*Vencord → Themes → Open Themes Folder*). Then turn it on in the Themes tab. [`Apparent.offline.theme.css`](Apparent.offline.theme.css) holds the whole theme in one file and works without internet.

## ⚙️ Settings

Open the theme file. Every setting is at the top, and Discord updates as soon as you save.

| Setting | What it does |
| --- | --- |
| `--apparent-accent` | Accent colour. By default it follows *Appearance → Color*. Set a colour such as `#ff4d6d` to pin it. |
| `--apparent-accent-2` | Second glow colour. It follows the colour theme too. |
| `--apparent-wallpaper` | `none` for the glow, or `url(https://…)` for your own picture. |
| `--apparent-wallpaper-filter` | `none`, or e.g. `blur(12px)` to soften a busy wallpaper. |
| `--apparent-shade` | How much the wallpaper is dimmed (lightened on the light theme). |
| `--apparent-glass-panels` / `-chat` / `-cards` / `-floating` | How solid each layer is, from `0%` (clear) to `100%` (solid). |
| `--apparent-floating-filter` | Frosted blur behind menus and popouts. Set it to `none` for the fastest setting. |
| `--apparent-font` | The font, e.g. `"Franklin Gothic Medium"` (comes with Windows). |
| `--apparent-hide-…-button` | `on` hides that button, `off` shows it. |

## 🧩 Apparent x CreArts

[CreArts](https://github.com/Fractyre/CreArts-Discord) has a great layout (floating rounded panels, a combined server and channel column, new icons, tags), but it uses its own fixed palette, which clashes when you change Appearance. The combined version keeps that layout and points every CreArts colour at Apparent's glass and accent. It also fixes a few things on top:

- The server column is frameless, so it matches the background.
- There's room for Discord's fourth button (the game controller) at the bottom.
- Servers fade at the list edges instead of being cut off.

CreArts' modules load from CreArts' own site, and you can switch each one off at the top of the file.

## 🛠️ How it works

Discord colours its surfaces with variables such as `--background-base-lower`, and mixes the colour you picked in Appearance into them (`--custom-theme-base-color`). Apparent:

1. builds its glass from the same recipe, so a colour theme tints the glass too (`src/10-palette.css`);
2. points Discord's surface variables at those glass levels (`src/20-surfaces.css`);
3. paints the glow or wallpaper once, on Discord's background layer (`src/30-backdrop.css`);
4. keeps everything that opens on top solid enough that nothing bleeds through (`src/40-floating.css`);
5. adds the animations (`src/45-motion.css`);
6. rebuilds Discord's blurple colour ramp from your accent (`src/50-accent-ramp.css`, generated by `tools/ramp.py`).

### Building

Edit the files in `src/`, then run:

```powershell
powershell -ExecutionPolicy Bypass -File build.ps1
```

This writes `dist/apparent.css`, `Apparent.theme.css`, `Apparent.offline.theme.css` and `Apparent-CreArts.theme.css`. Commit them all.

## 💜 Credits

- Inspired by [ClearVision](https://github.com/ClearVision/ClearVision-v7) (Apache-2.0). Apparent is written from scratch and doesn't copy its code.
- The combined version loads [CreArts](https://github.com/Fractyre/CreArts-Discord) by corellan and fractyre (MIT).

## 📄 License

[MIT](LICENSE)
