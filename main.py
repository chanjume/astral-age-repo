"""Astral Age Sprint entrypoint.

Runs in make.fun's sandbox (Python 3.13, standard library only, no network).
Copies the pre-built keyframes sheet (keyframes.jpg, made from video.mp4
with the exact ffmpeg/ffprobe commands in RULES.txt) to /output/entry.png
and prints that path.
"""

import os
import shutil


def main() -> None:
    here = os.path.dirname(os.path.abspath(__file__))
    src = os.path.join(here, "keyframes.jpg")
    out_dir = os.environ.get("MAKEFUN_OUTPUT_DIR", "/output")
    out = os.path.join(out_dir, "entry.png")
    os.makedirs(out_dir, exist_ok=True)
    shutil.copyfile(src, out)
    print(out)


if __name__ == "__main__":
    main()
