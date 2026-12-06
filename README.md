# gruvbox

Recolour any image with the [gruvbox](https://github.com/morhetz/gruvbox) dark palette.

## Requirements

Python 3 with numpy and Pillow (on Arch: `pacman -S python-numpy python-pillow`).

## Install

```sh
./install.sh
```

This links `gruvbox` into `~/.local/bin`.

## Usage

```sh
gruvbox photo.jpg                # writes photo-gruvbox.jpg beside it
gruvbox photo.jpg out.png        # or name the output yourself
gruvbox -m smooth photo.jpg      # smooth recolour, keeps gradients
gruvbox -m flat icon.png         # flat, posterised palette colours
gruvbox -f photo.jpg             # overwrite an existing output
```

### Modes

| Mode | Result |
| --- | --- |
| `dither` (default) | Only exact palette colours, Floyd–Steinberg dithered: a grainy, retro look. |
| `smooth` | Pulls every colour toward the palette through a 3D LUT built in Oklab, keeping gradients and shading. Best for photos and wallpapers. |
| `flat` | Snaps each pixel to the perceptually nearest palette colour, with no dithering. Best for pixel art and icons. |

### Smooth-mode options

- `-s`, `--smoothness` (default `0.05`): blend radius in Oklab. Higher is softer; lower approaches `flat`.
- `-l`, `--lightness` (default `0`): how much of the original lightness to keep, from 0 to 1.

Transparency is preserved, except when writing JPEG.

## License

MIT
