# Dual — Modern Dual-Tone Linux Icon & Cursor Theme

**Light over deep.** Dual is a modern, geometric **Linux icon theme** and **cursor theme** for **GNOME**, **KDE Plasma**, **Cinnamon**, **MATE**, **XFCE**, **Unity**, and **Pantheon**. Every icon is built on a unified OKLCH palette with a light upper half over a deep lower half, soft rim lighting, and crisp white or dual-tone glyphs—giving your desktop clean visual depth without harsh long shadows.

![Dual Linux Icon Theme Preview](preview.png)

## Highlights

- **1,264+ Full-Colour Scalable SVG Icons** — Apps, Flatpak / Flathub applications, programming language file types (TIOBE top 50), folders, devices, status indicators, and emblems, colour-matched to each app's brand identity.
- **795 Native Symbolic Icons** — Complete coverage for **GNOME Shell**, **GTK 4 / libadwaita**, **GTK 3**, **GNOME Settings**, **Nautilus**, and panel indicators in a cohesive disc-with-cutout design.
- **6 Folder Colour Variants + Classic Folder Shape** — Ships with Slate (default), `Dual-Emerald`, `Dual-Garnet`, `Dual-Ruby`, `Dual-Sapphire`, `Dual-Turquoise`, and `Dual-Folders`.
- **Matching Linux Cursor Theme (`Dual-Cursors`)** — Graphite, Paper, and Tonal cursor sets (with all five folder accents) for **Wayland**, **X11**, and **Hyprland**, available as pre-built archives on the [Releases](https://github.com/rudrab/dual/releases) page.
- **Zero Build Dependencies** — Ready-to-install SVG icon theme with no compilation required. Works out of the box on **Fedora**, **Ubuntu**, **Arch Linux**, **Debian**, **openSUSE**, **Linux Mint**, and **Pop!_OS**.

## Quick Install

Clone the repository and run the included installer:

```sh
git clone https://github.com/rudrab/dual.git
cd dual
./install.sh
```

### Enable the Icon Theme

- **GNOME** (via terminal or **GNOME Tweaks** → *Appearance* → *Icons*):
  ```sh
  gsettings set org.gnome.desktop.interface icon-theme 'Dual'
  ```
- **KDE Plasma**: *System Settings* → *Colors & Themes* → *Icons* → select **Dual**.
- **Cinnamon / MATE / XFCE**: Open your desktop's *Appearance* or *Themes* settings and select **Dual**.

### Installer Options

```sh
sudo ./install.sh --dest /usr/share/icons   # System-wide installation
./install.sh --desktop kde                  # Desktop icon fallbacks: gnome (default), kde, mate, cinnamon, unity, pantheon
./install.sh --uninstall                    # Remove Dual icon themes from the install directory
```

## Folder & Cursor Variants

| Theme Name | Style |
| --- | --- |
| `Dual` | Default Slate folders + full app, mime, device, and symbolic icon set |
| `Dual-Emerald` | Emerald green folder accent |
| `Dual-Garnet` | Warm garnet folder accent |
| `Dual-Ruby` | Deep ruby red folder accent |
| `Dual-Sapphire` | Sapphire blue folder accent |
| `Dual-Turquoise` | Turquoise teal folder accent |
| `Dual-Folders` | Classic folder-shaped silhouette instead of circular folders |
| `Dual-Squircle` | The full icon set on a continuous-curve squircle canvas instead of circles |
| `Dual-Squircle-*` | The same folder variants for the squircle set (`-Emerald`, `-Garnet`, `-Ruby`, `-Sapphire`, `-Turquoise`, `-Folders`) |
| `Dual-Cursors` | Matching Graphite, Paper, and Tonal cursors ([download from Releases](https://github.com/rudrab/dual/releases)) |

All `Dual-*` folder variants inherit the main `Dual` theme, so keep `Dual` installed alongside any colour variant. Likewise, `Dual-Squircle-*` variants need `Dual-Squircle`.

## Visual Language

- **Circles** — Applications, status indicators, and emblems
- **Circles with paper stack** (or classic folders in `Dual-Folders`) — Folders and places
- **Folded-corner pages** — File types and MIME icons
- **Squircles** — Hardware devices and categories

## Upgrading from Legacy Dual (v6)

The previous single-directory layout is preserved on the [`v6-legacy`](https://github.com/rudrab/dual/tree/v6-legacy) branch and tag. If you previously cloned this repository directly into `~/.local/share/icons/dual`, remove that directory and install the new release using `./install.sh` above.

## License

Dual is free and open-source software. See [LICENSE](LICENSE) for details.
