#!/bin/bash
# Builds video.mp4 for "Astral Age Sprint: One Minute of Star Magic".
#
# Input:  scenes/scene-N.webp  (8 original vertical illustrations, generated
#         for this entry; see prompts.md for the generation prompts)
# Output: video.mp4 (1080x1920, H.264 + AAC, 48 s) and keyframes.jpg
#         (the judge's sheet, made with the exact commands from RULES.txt).
#
# Each shot is 6 seconds with a slow Ken Burns zoom; the audio is an ambient
# synth pad synthesized from sine oscillators with ffmpeg — no borrowed
# footage, art or music anywhere in the video. Requires ffmpeg/ffprobe.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p shots

FONT=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf
FONT2=/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf

# One 6 s shot per scene: slow zoom in on odd shots, zoom out on even ones.
mkshot() {
  local img="$1" n="$2" extra="${3:-}"
  local z
  if (( n % 2 == 1 )); then z="1+0.0006*on"; else z="1.12-0.0006*on"; fi
  ffmpeg -v error -y -loop 1 -framerate 30 -i "$img" \
    -vf "scale=2160:3840,zoompan=z='$z':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=180:s=1080x1920:fps=30$extra,format=yuv420p" \
    -t 6 -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p "shots/shot$n.mp4"
}
mkshot scenes/scene-1.webp 1
mkshot scenes/scene-2.webp 2
mkshot scenes/scene-3.webp 3
mkshot scenes/scene-4.webp 4
mkshot scenes/scene-5.webp 5
mkshot scenes/scene-6.webp 6
mkshot scenes/scene-7.webp 7
# Shot 8 carries the title card in its last 5 seconds.
mkshot scenes/scene-8.webp 8 ",drawtext=fontfile=$FONT:text='ASTRAL AGE':fontsize=120:fontcolor=0xFFD97A:borderw=3:bordercolor=black:x=(w-text_w)/2:y=h-330:enable='between(t,1,6)',drawtext=fontfile=$FONT2:text='EPISODE ONE  ·  THE STAR MAP AWAKENS':fontsize=34:fontcolor=white:borderw=2:bordercolor=black:x=(w-text_w)/2:y=h-240:enable='between(t,1,6)'"

printf "file 'shots/shot%d.mp4'\n" 1 2 3 4 5 6 7 8 > concat.txt
ffmpeg -v error -y -f concat -safe 0 -i concat.txt -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p \
  -vf "fade=t=in:st=0:d=0.8,fade=t=out:st=47.2:d=0.8" -an video_nosound.mp4

# Ambient synth pad: layered sines (A2 E3 C4 E4 B4 E5) with echo for space.
ffmpeg -v error -y \
  -f lavfi -i "sine=frequency=110:sample_rate=48000:duration=48" \
  -f lavfi -i "sine=frequency=164.81:sample_rate=48000:duration=48" \
  -f lavfi -i "sine=frequency=261.63:sample_rate=48000:duration=48" \
  -f lavfi -i "sine=frequency=329.63:sample_rate=48000:duration=48" \
  -f lavfi -i "sine=frequency=493.88:sample_rate=48000:duration=48" \
  -f lavfi -i "sine=frequency=659.25:sample_rate=48000:duration=48" \
  -filter_complex "[0]volume=0.30[a0];[1]volume=0.22[a1];[2]volume=0.20[a2];[3]volume=0.14[a3];[4]volume=0.10[a4];[5]volume=0.08[a5];[a0][a1][a2][a3][a4][a5]amix=inputs=6:normalize=0,tremolo=f=0.1:d=0.35,aecho=0.8:0.7:120|180:0.25|0.18,lowpass=f=3200,afade=t=in:st=0:d=2,afade=t=out:st=46:d=2,volume=0.9[aout]" \
  -map "[aout]" -c:a aac -b:a 128k audio.m4a

ffmpeg -v error -y -i video_nosound.mp4 -i audio.m4a -c:v copy -c:a aac -b:a 128k -shortest video.mp4

# The judge's sheet: exactly the commands from RULES.txt.
D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 video.mp4)
for i in 0 1 2 3 4 5 6 7; do
  T=$(awk -v i=$i -v d="$D" 'BEGIN { printf "%.3f", (i + 0.5) * d / 8 }')
  ffmpeg -v error -y -ss "$T" -i video.mp4 -frames:v 1 \
    -vf "scale=248:441:force_original_aspect_ratio=decrease,pad=248:441:(ow-iw)/2:(oh-ih)/2:black" still-$i.png
done
ffmpeg -v error -y -i still-%d.png -vf "tile=4x2:padding=4:color=black" -frames:v 1 -q:v 3 keyframes.jpg
rm -f still-*.png video_nosound.mp4 audio.m4a
rm -rf shots concat.txt
ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_type,codec_name,width,height -of default=noprint_wrappers=1 video.mp4
ls -la video.mp4 keyframes.jpg
