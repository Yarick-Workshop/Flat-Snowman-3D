Shield: [![CC BY-SA 4.0][cc-by-sa-shield]][cc-by-sa]

This work is licensed under a
[Creative Commons Attribution-ShareAlike 4.0 International License][cc-by-sa].

[![CC BY-SA 4.0][cc-by-sa-image]][cc-by-sa]

[cc-by-sa]: http://creativecommons.org/licenses/by-sa/4.0/
[cc-by-sa-image]: https://licensebuttons.net/l/by-sa/4.0/88x31.png
[cc-by-sa-shield]: https://img.shields.io/badge/License-CC%20BY--SA%204.0-lightgrey.svg

# Flat Snowman/Snow woman 3D Model
<p align="center" width="100%">
    <img width="40%" src="media/logo.png">
</p>

The 3D model was designed to be produced on a 3D printer. It is easy to print and doesn't require any supports.

⚠️ **In case of any questions** – do not hesitate to contact the author in Telegram group ([see below](#contact-me)) and ask.

## HOWTO
⚠️ Before assembling read the topic to the bottom!

This 3D model is highly customizable. So you can configure it for you needs. Open [Snowman-Main.scad](Snowman-Main.scad) in OpenSCAD to customize and render the model ([Snowman-Library.scad](Snowman-Library.scad) and [Geometry-Helpers.scad](Geometry-Helpers.scad) are module-only libraries and will show an empty preview if opened directly).

### Choosing the Snowman's Mood 😊
Your snowman doesn't always have to wear the same expression — you can set its mood right in OpenSCAD's **Customizer** panel (`Window -> Customizer` if it isn't visible):
* **Set a mood:** Open the **Drawing** section and adjust **`drawing_mood`** anywhere from `-1` (grumpy/frowning) through `0` (neutral) to `1` (happy/smiling).
* **Compare moods side by side:** In the **Preview** section, set **`preview_mode`** to **Mood Trio - Bad/Normal/Good** (`mood_trio`) to see all three expressions together. Just remember to switch it back to **Normal Snowman** (`normal`) before exporting your STL.
* **Watch it animate:** Tick **`drawing_animate_mood`** in the **Drawing** section and use OpenSCAD's `View -> Animate` to see the expression transition smoothly.

If you do not need any customizations and would only like to have the same **Snowman Christmas tree decoration**  as I have – you can download prerendered STL files: 
 * v2 with moods — 12 pre-rendered STLs (sad, serious, smiling; flat & chamfered; smooth & low-poly): https://www.thingiverse.com/thing:7453449, https://t.me/YarickWorkshop/859, https://t.me/YarickWorkshop/860;
 * https://www.thingiverse.com/thing:6894562 - v1 (classic smiling snowman, both options);
 * https://t.me/YarickWorkshop/581 - v1 with chamfers;
 * https://t.me/YarickWorkshop/582 - v1 angular version.

There are the following options to get a colored model:
  * Use a multi-color 3D printer;
  * Print the model and color it manually;
  * Use the Prusa's [Color change](https://help.prusa3d.com/article/color-change_1687) functionality and print. If you have any other slicers, just google, they all probably have a similar option.

## Render Animation

Use [render-animation.sh](render-animation.sh) to render a sequence of PNG frames sweeping `$t` across `[0, 1)` (one seamless mood cycle, matching OpenSCAD's `View -> Animate`) over `<steps>` frames for creating a GIF or video:

```bash
./render-animation.sh <steps> [output_dir] [openscad_args...]
```

* `steps` — positive integer number of frames (`> 0`). Zero, negative, or non-integer values are rejected.
* `output_dir` — optional destination directory for `frame_XXXX.png` files (default: `renders`). Must be empty or not yet exist to prevent unexpected overwriting.
* `openscad_args` — optional extra OpenSCAD CLI arguments (for example, `-D rounding_chamfer=true`).

Optional environment variables:
* `IMG_SIZE` — PNG dimensions as `W,H` (default: `1080,1920`).
* `COLORSCHEME` — OpenSCAD colorscheme (default: `DeepOcean`).

Example (36 frames with chamfers enabled):

```bash
./render-animation.sh 36 renders -D rounding_chamfer=true
```

> **Headless Linux note:** OpenSCAD requires an OpenGL display for PNG export. If running without an active X11 display, wrap the command with `xvfb-run -a ./render-animation.sh 36`.

### Converting frames to GIF or video

Using `ffmpeg`:

```bash
# MP4 video (15 fps)
ffmpeg -framerate 15 -i renders/frame_%04d.png -c:v libx264 -pix_fmt yuv420p snowman.mp4

# Animated GIF (15 fps)
ffmpeg -framerate 15 -i renders/frame_%04d.png -vf "split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" snowman.gif
```

## Support
If you like this project and would like to support my work:
  - Patreon: https://www.patreon.com/YarickWorkshop

## Contact me
To follow the progress go to my channels:
  - Telegram: https://t.me/YarickWorkshop/870
  - YouTube: https://www.youtube.com/@yarick-workshop

Yeah, they both are in Russian, but **if you have any questions** – contact me in either Telegram channel (see above) or Mail: techno.man.983@gmail.com. I can communicate in English without any problems. 

⚠️ **Pay attention**: I do not respond to any comments on YouTube (despite I read them). Why? It is a HUGE secret 🙃
