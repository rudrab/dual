# Dual — Modern Dual-Tone Linux Icon & Cursor Theme

**Light over deep.** Dual is a modern, geometric **Linux icon theme** and **cursor theme** for **GNOME**, **KDE Plasma**, **Cinnamon**, **MATE**, **XFCE**, **Unity**, and **Pantheon**. Every icon is built on a unified OKLCH palette with a light upper half over a deep lower half, soft rim lighting, and crisp white or dual-tone glyphs—giving your desktop clean visual depth without harsh long shadows.

![Dual icon theme preview: circle set on top, squircle set below](preview.png)

*Top: `Dual`, on circles. Bottom: `Dual-Squircle`, the same icons on squircles, with its folder colours.*

## Highlights

- **Two Canvas Shapes: Circle or Squircle** — `Dual` puts apps and folders on circles; `Dual-Squircle` uses a continuous-curve squircle with the same colours and glyphs. Both are complete sets, symbolic icons included.
- **1,270+ Full-Colour Scalable SVG Icons** — Apps, Flatpak / Flathub applications, programming language file types (TIOBE top 50), folders, devices, status indicators, and emblems, colour-matched to each app's brand identity.
- **795 Native Symbolic Icons** — Complete coverage for **GNOME Shell**, **GTK 4 / libadwaita**, **GTK 3**, **GNOME Settings**, **Nautilus**, and panel indicators in a cohesive cutout design: a disc in `Dual`, a squircle in `Dual-Squircle`.
- **6 Folder Colour Variants + Classic Folder Shape** — Ships with Slate (default), `Dual-Emerald`, `Dual-Garnet`, `Dual-Ruby`, `Dual-Sapphire`, `Dual-Turquoise`, and `Dual-Folders`, all available for the squircle set too (`Dual-Squircle-Emerald`, ...).
- **Matching Linux Cursor Theme (`Dual-Cursors`)** — Graphite, Paper, and Tonal cursor sets (with all five folder accents) for **Wayland**, **X11**, and **Hyprland**, available as pre-built archives on the [Releases](https://github.com/rudrab/dual/releases) page.
- **Zero Build Dependencies** — Ready-to-install SVG icon theme with no compilation required. Works out of the box on **Fedora**, **Ubuntu**, **Arch Linux**, **Debian**, **openSUSE**, **Linux Mint**, and **Pop!_OS**.

## Quick Install

Clone the repository and run the included installer:

```sh
git clone https://github.com/rudrab/dual.git
cd dual
./install.sh
```

This installs both icon sets and all their folder variants.

### Install from a Release Archive

Download what you want from the [Releases](https://github.com/rudrab/dual/releases) page and unpack it into your icons folder. This is also how you get the cursors:

| Archive | Contents |
| --- | --- |
| `Dual-Icons.tar.xz` | `Dual` and its folder variants |
| `Dual-Squircle-Icons.tar.xz` | `Dual-Squircle` and its folder variants |
| `Dual-Cursors.tar.xz` | All cursor themes |

```sh
mkdir -p ~/.local/share/icons
tar -xJf Dual-Squircle-Icons.tar.xz -C ~/.local/share/icons
```

### Enable the Icon Theme

- **GNOME** (via terminal or **GNOME Tweaks** → *Appearance* → *Icons*):
  ```sh
  gsettings set org.gnome.desktop.interface icon-theme 'Dual'            # circles
  gsettings set org.gnome.desktop.interface icon-theme 'Dual-Squircle'   # squircles
  gsettings set org.gnome.desktop.interface cursor-theme 'Dual-Cursors'  # cursors, from the release archive
  ```
- **KDE Plasma**: *System Settings* → *Colors & Themes* → *Icons* → select **Dual** or **Dual-Squircle**.
- **Cinnamon / MATE / XFCE**: Open your desktop's *Appearance* or *Themes* settings and select **Dual** or **Dual-Squircle**.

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

In `Dual`, the shape tells you what an icon is. In `Dual-Squircle`, the circles below become squircles and file types stay pages.

- **Circles** — Applications, status indicators, and emblems
- **Circles with paper stack** (or classic folders in `Dual-Folders`) — Folders and places
- **Folded-corner pages** — File types and MIME icons
- **Squircles** — Hardware devices and categories

## Upgrading from Legacy Dual (v6)

The previous single-directory layout is preserved on the [`v6-legacy`](https://github.com/rudrab/dual/tree/v6-legacy) branch and tag. If you previously cloned this repository directly into `~/.local/share/icons/dual`, remove that directory and install the new release using `./install.sh` above.

## License

Dual is free and open-source software. See [LICENSE](LICENSE) for details.
