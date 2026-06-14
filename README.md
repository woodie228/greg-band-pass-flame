# Greg Band Pass for Autodesk Flame

Greg Band Pass is a practical Matchbox shader for Autodesk Flame that isolates and enhances mid-frequency image detail using a difference-of-blurs band-pass approach.

It is meant for real-world finishing work where you want controllable texture, pore/detail emphasis, edge texture exploration, or a clean preview of a specific detail band without leaving Flame.

## Screenshots

### Flame Schematic

![Greg Band Pass Flame schematic](docs/greg_band_pass_flame_schematic.png)

### Source Plate

![Source plate before Greg Band Pass](docs/greg_band_pass_source_plate.png)

### Band-Pass Detail Output

![Greg Band Pass detail output](docs/greg_band_pass_detail_output.png)

## What It Does

- Builds a band-pass detail layer from two blur scales.
- Uses `Fine Radius` to remove the smallest texture.
- Uses `Coarse Radius` to remove broader structure.
- Subtracts the coarse blur from the fine blur to isolate the mid-band detail.
- Can enhance the original image or preview the isolated detail pass.

## Controls

- `Output Mode`: choose `Enhance`, `Signed Detail`, or `Absolute Detail`.
- `Fine Radius`: smaller blur radius in pixels.
- `Coarse Radius`: larger blur radius in pixels.
- `Gain`: master detail gain.
- `Positive Gain`: extra gain for positive detail values.
- `Negative Gain`: extra gain for negative detail values.
- `Detail Bias`: shifts what lands in the positive or negative side of the band.
- `Soft Clip`: compresses strong detail values to avoid harsh clipping.
- `Mix`: blends between the original source and the filtered result.
- `Monochrome`: collapses the isolated band to luminance.
- `Affect Alpha`: applies the same filtering behavior to alpha.

## Suggested Starting Points

### Skin / Texture Separation

- `Fine Radius`: `1.5`
- `Coarse Radius`: `8.0`
- `Gain`: `1.5`
- `Positive Gain`: `1.0`
- `Negative Gain`: `1.0`
- `Detail Bias`: `0.0`
- `Soft Clip`: `0.0`
- `Mix`: `1.0`
- `Output Mode`: `Enhance`

### Detail Preview

- `Fine Radius`: `2.0`
- `Coarse Radius`: `12.0`
- `Gain`: `2.5`
- `Positive Gain`: `1.0`
- `Negative Gain`: `1.0`
- `Detail Bias`: `0.0`
- `Soft Clip`: `0.0`
- `Mix`: `1.0`
- `Output Mode`: `Signed Detail`

## Install

Copy the files from `matchbox/` into a Flame Matchbox shader folder, for example:

```bash
/opt/Autodesk/user/<user_version>/matchbox/shaders/FILTERS/
```

The compiled `greg_band_pass.mx` is included for convenience. If you prefer to compile locally, keep `greg_band_pass.glsl` and `greg_band_pass.xml` together and build with Autodesk's `shader_builder`.

## Files

- `matchbox/greg_band_pass.glsl`
- `matchbox/greg_band_pass.xml`
- `matchbox/greg_band_pass.mx`

## Notes

- Written for GLSL 120 for broad Flame compatibility, especially on macOS.
- Uses a difference-of-blurs method rather than an FFT-domain filter, which keeps it practical for interactive Matchbox work.
- Commercial use is permitted.
- This shader is original work by Ryan Wood and is not a port of third-party shader code.
- Contact: ryan@truenorthcreativetech.com

## License

Greg Band Pass is released under the MIT License. See [LICENSE](LICENSE).

Commercial use, modification, distribution, and derivative works are permitted under the terms of the MIT License.
