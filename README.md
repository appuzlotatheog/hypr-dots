# hypr-dots

My personal Hyprland desktop configuration, built on top of [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) (illogical-impulse).

This is a monochrome-focused rice with red accent colors, custom desktop widgets, dot-matrix typography, and a frosted glass aesthetic. It runs QuickShell for the panel/widget layer and Hyprland as the compositor.

![Desktop Preview](preview.png)

---

## What's in this rice

**Typography**
- Custom dot-matrix fonts (Ndot 55, Ndot 57) for clocks and numeric displays
- NType 82 and Lettera Mono for technical UI elements
- Inter and Space Grotesk for body text

**Color scheme**
- Monochrome palette generated dynamically from the wallpaper via Matugen
- Hard red (#ff003c) accent on active elements, sliders, workspace indicators

**Desktop widgets** (all configurable via Super+I > Widgets)
- Music player — MPRIS-connected frosted glass card with album art and playback controls
- System monitor — CPU, RAM, and battery/swap readout with circular progress rings
- Calendar/date — circular date display with dot-matrix numerals
- Battery grid — 20-dot charge indicator with pulse animation while charging
- Fun facts — rotating tech trivia card
- Zen search — pill-shaped search bar that opens queries in Zen Browser
- Recent apps — quick-launch buttons for your 5 most recent windows

**Window styling**
- 2px borders with a white-to-red gradient on active windows
- Flat dark borders on inactive windows
- 12px corner radius, no drop shadows

**Other**
- Hyprlock and Hypridle configs included
- Matugen templates for GTK3, GTK4, Fuzzel, and KDE color integration
- A sample wallpaper is included in the `wallpapers/` directory

---

## Dependencies

You need a working [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) installation first. This rice is a layer on top of that, not a standalone config.

Beyond what end-4 already pulls in, you will need:
- `hyprland` (obviously)
- `quickshell` (the shell/widget framework)
- `matugen` (material color generation)
- `grim` (screenshots, optional)
- `zen-browser` (if you want the search widget to work)

On Arch, most of these are available through the AUR or community repos. The end-4 install script handles the bulk of it.

---

## Installation

**Back up your existing configs first.** The installer will ask before overwriting anything, but mistakes happen.

```bash
git clone https://github.com/appuzlotatheog/hypr-dots.git
cd hypr-dots
chmod +x install.sh
./install.sh
```

The installer does the following:
1. Copies the QuickShell configuration to `~/.config/quickshell/ii/`
2. Copies the Hyprland configuration to `~/.config/hypr/`
3. Copies the illogical-impulse config to `~/.config/illogical-impulse/`
4. Copies the Matugen templates to `~/.config/matugen/`
5. Installs the custom fonts to `~/.local/share/fonts/` and rebuilds the font cache
6. Optionally copies the included wallpaper

After installation, reload Hyprland (`Super+Shift+R` or `hyprctl reload`) and QuickShell will pick up the new config automatically.

---

## Configuration

Open the settings panel with `Super+I`. The Widgets tab has sub-tabs for each desktop widget where you can toggle them on/off, adjust scale, and set X/Y coordinates.

The color scheme is driven by your wallpaper. Change your wallpaper and Matugen will regenerate the palette automatically. The red accent is baked into the Matugen template, so it stays consistent regardless of wallpaper.

---

## Credits

- [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) for the base configuration and the QuickShell framework
- Font files sourced from their respective open/retail distributions

---

## License

This is a personal dotfiles repo. Use whatever you find useful. The base framework belongs to [end-4](https://github.com/end-4/dots-hyprland) and carries its own license.
