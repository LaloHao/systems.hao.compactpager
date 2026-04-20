# Compact Pager

A minimal KDE Plasma widget for switching virtual desktops. Each desktop is rendered as a small colored rectangle — no labels, no clutter.

![Widget in panel](docs/desktop-preview.png)

## Features

- Click any cell to switch to that desktop
- Scroll wheel cycles through desktops
- Three display modes: plain, numbered, or with window thumbnails
- Configurable cell size, spacing, and colors for active/inactive desktops

## Installation

```bash
kpackagetool6 --install .
```

Then add the widget from the KDE panel's "Add Widgets" menu.

## Configuration

Right-click the widget and select "Configure Compact Pager..." to open the settings dialog.

![Configuration dialog](docs/config-all-settings.png)

| Option | Default | Description |
|--------|---------|-------------|
| Cell width | 24 px | Width of each desktop cell (8–200 px) |
| Cell height | 18 px | Height of each desktop cell (8–200 px) |
| Cell spacing | 3 px | Gap between cells (0–20 px) |
| Display mode | Color only | See below |
| Active desktop color | `#00ff00` | Color for the currently active desktop |
| Inactive desktop color | `#333333` | Color for all other desktops |

### Display modes

![Display mode options](docs/config-display-mode.png)

| Mode | Description |
|------|-------------|
| Color only | Plain colored rectangles |
| Number + color | Rectangles with the desktop number centered |
| Thumbnails | Scaled window positions overlaid on each cell, plus number |

## License

GPL-2.0+
