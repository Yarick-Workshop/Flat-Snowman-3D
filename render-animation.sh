#!/usr/bin/env bash
set -euo pipefail

usage() {
    cat <<EOF
Usage: $(basename "$0") <steps> [output_dir] [openscad_args...]

Render Snowman-Main.scad across \$t in [0, 1) (one seamless mood cycle).

Arguments:
  steps          Positive integer number of frames (must be > 0)
  output_dir     Directory for rendered PNG frames (default: renders)
  openscad_args  Optional extra arguments passed to openscad
                 (e.g. -D rounding_chamfer=true)

Environment variables:
  IMG_SIZE       Output PNG resolution as W,H (default: 1024,1024)
  COLORSCHEME    OpenSCAD colorscheme (default: DeepOcean)
EOF
}

if [[ $# -lt 1 ]]; then
    echo "Error: missing required <steps> parameter." >&2
    usage >&2
    exit 1
fi

if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    usage
    exit 0
fi

steps="$1"
shift

if [[ ! "$steps" =~ ^[0-9]+$ ]] || (( steps <= 0 )); then
    echo "Error: <steps> must be a positive integer greater than 0 (got: '$steps')." >&2
    exit 1
fi

output_dir="renders"
if [[ $# -ge 1 && "$1" != -* ]]; then
    output_dir="${1:-renders}"
    shift
fi

if ! command -v openscad >/dev/null 2>&1; then
    echo "Error: 'openscad' command not found in PATH." >&2
    exit 1
fi

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
scad_file="${script_dir}/Snowman-Main.scad"

if [[ ! -f "$scad_file" ]]; then
    echo "Error: '$scad_file' not found." >&2
    exit 1
fi

img_size="${IMG_SIZE:-1024,1024}"
colorscheme="${COLORSCHEME:-DeepOcean}"

if [[ -e "$output_dir" ]]; then
    if [[ ! -d "$output_dir" ]]; then
        echo "Error: '$output_dir' exists and is not a directory." >&2
        exit 1
    fi
    if [[ -n "$(ls -A -- "$output_dir")" ]]; then
        echo "Error: destination folder '$output_dir' is not empty. Please use an empty folder to prevent unexpected overwriting." >&2
        exit 1
    fi
else
    mkdir -p -- "$output_dir"
fi

max_index=$(( steps - 1 ))
pad_width=${#max_index}
if (( pad_width < 4 )); then
    pad_width=4
fi

# Camera orientation:
# - rz=270 stands the snowman upright (+X head at top, base at bottom)
# - ry=12, rx=-10 angles the camera slightly to the right and from above (top)
#   so the snowman faces the camera with 3D depth visible on the right/top
# - --autocenter --viewall ensures the entire snowman fits inside the frame
camera_args=(
    "--autocenter"
    "--viewall"
    "--projection=p"
    "--camera=0,0,0,-10,12,270,0"
)

for (( i = 0; i < steps; i++ )); do
    t_val="$(LC_NUMERIC=C awk -v i="$i" -v n="$steps" 'BEGIN { printf "%.6f", i / n; }')"

    printf -v frame_name "frame_%0*d.png" "$pad_width" "$i"
    output_file="${output_dir}/${frame_name}"

    echo "Rendering [$(( i + 1 ))/${steps}] \$t=${t_val} -> ${output_file}"

    # OpenSCAD 2021.01 ignores -D '$t=...', so pass the evaluated mood directly
    openscad \
        -o "$output_file" \
        -D 'preview_mode="normal"' \
        -D 'drawing_animate_mood=false' \
        -D "drawing_mood=cos(360*${t_val})" \
        --imgsize="$img_size" \
        --colorscheme="$colorscheme" \
        "${camera_args[@]}" \
        "$@" \
        "$scad_file"
done

echo "Done. Rendered ${steps} frame(s) into '${output_dir}'."
