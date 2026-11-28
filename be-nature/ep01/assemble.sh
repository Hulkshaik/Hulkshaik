#!/usr/bin/env bash
# BE NATURE — Ep01 "The Pill Generation" assembler.
# Cuts shots to their slots, applies one shared vintage grade, builds the
# title card, places Telugu VO cues, ducks music/ambience, normalises loudness.
#
#   ./assemble.sh            final render  -> out/be_nature_ep01.mp4
#   ./assemble.sh --preview  missing shots become labelled placeholder frames
set -euo pipefail
cd "$(dirname "$0")"

W=1080; H=1920; FPS=24
PREVIEW=0; [[ "${1:-}" == "--preview" ]] && PREVIEW=1
FONT_BOLD="${FONT_BOLD:-/usr/share/fonts/truetype/dejavu/DejaVuSerif-Bold.ttf}"
FONT_REG="${FONT_REG:-/usr/share/fonts/truetype/dejavu/DejaVuSerif.ttf}"
[[ -f "$FONT_REG" ]] || FONT_REG="$FONT_BOLD"

TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
mkdir -p out

# Shared look: mono + subtle sepia, contrast, flicker, grain, vignette, scanlines
GRADE="hue=s=0,colorbalance=rm=0.06:bm=-0.06:rh=0.05:bh=-0.05,\
eq=contrast=1.18:brightness=-0.03:eval=frame:gamma='1+0.025*sin(n*2.1)+0.015*sin(n*0.37)',\
noise=alls=18:allf=t+u,vignette=PI/4.5,drawgrid=w=iw:h=4:t=1:c=black@0.10"

FIT="scale=${W}:${H}:force_original_aspect_ratio=increase,crop=${W}:${H},fps=${FPS},setsar=1,format=yuv420p"

i=0; CUM=0; : > "$TMP/list.txt"
while read -r shot dur; do
  [[ -z "${shot:-}" || "$shot" == \#* ]] && continue
  i=$((i+1)); seg="$TMP/$(printf %02d $i).mp4"
  # frame-accurate slot: cut on the cumulative timeline so VO cues never drift
  fr=$(awk -v c="$CUM" -v d="$dur" -v f=$FPS 'BEGIN{a=int(c*f+0.5); b=int((c+d)*f+0.5); print b-a}')
  CUM=$(awk -v c="$CUM" -v d="$dur" 'BEGIN{print c+d}')
  dur=$(awk -v n="$fr" -v f=$FPS 'BEGIN{printf "%.6f", n/f}')
  if [[ "$shot" == "TITLE" ]]; then
    # 0.6s black, then title fades in
    ffmpeg -nostdin -v error -f lavfi -i "color=black:s=${W}x${H}:r=${FPS}:d=${dur}" -vf "\
drawtext=fontfile=${FONT_BOLD}:text='BE NATURE':fontsize=120:fontcolor=0xEDE3CF:x=(w-tw)/2:y=h/2-150:alpha='if(lt(t,0.6),0,min(1,(t-0.6)/0.8))',\
drawtext=fontfile=${FONT_REG}:text='THE FIRST HUMAN.':fontsize=50:fontcolor=0xCFC3AA:x=(w-tw)/2:y=h/2+20:alpha='if(lt(t,1.0),0,min(1,(t-1.0)/0.8))',\
drawtext=fontfile=${FONT_REG}:text='THE ETERNAL OBSERVER.':fontsize=50:fontcolor=0xCFC3AA:x=(w-tw)/2:y=h/2+95:alpha='if(lt(t,1.0),0,min(1,(t-1.0)/0.8))',\
format=yuv420p" -c:v libx264 -preset medium -crf 16 -frames:v "$fr" -an -y "$seg"
  elif [[ -f "shots/$shot.mp4" ]]; then
    ffmpeg -nostdin -v error -stream_loop -1 -i "shots/$shot.mp4" -t "$dur" -vf "$FIT,$GRADE" \
      -c:v libx264 -preset medium -crf 16 -frames:v "$fr" -an -y "$seg"
  elif [[ -f "shots/$shot.png" ]]; then
    # still keyframe: slow Ken Burns push-in
    frames=$fr
    ffmpeg -nostdin -v error -loop 1 -i "shots/$shot.png" -t "$dur" -vf "\
scale=$((W*2)):$((H*2)):force_original_aspect_ratio=increase,crop=$((W*2)):$((H*2)),\
zoompan=z='1+0.06*on/${frames}':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=${frames}:s=${W}x${H}:fps=${FPS},\
setsar=1,format=yuv420p,$GRADE" -c:v libx264 -preset medium -crf 16 -frames:v "$fr" -an -y "$seg"
  elif (( PREVIEW )); then
    ffmpeg -nostdin -v error -f lavfi -i "color=0x3a352d:s=${W}x${H}:r=${FPS}:d=${dur}" -vf "\
drawtext=fontfile=${FONT_BOLD}:text='${shot}':fontsize=160:fontcolor=white@0.8:x=(w-tw)/2:y=(h-th)/2,\
drawtext=fontfile=${FONT_REG}:text='%{pts\:hms}':fontsize=40:fontcolor=white@0.6:x=40:y=h-100,format=yuv420p,$GRADE" \
      -c:v libx264 -preset veryfast -crf 20 -frames:v "$fr" -an -y "$seg"
  else
    echo "Missing shots/$shot.mp4 (or .png). Use --preview for placeholders." >&2; exit 1
  fi
  echo "file '$seg'" >> "$TMP/list.txt"
  echo "  ✓ $shot ($dur s)"
done < shots.txt

ffmpeg -nostdin -v error -f concat -safe 0 -i "$TMP/list.txt" -c copy -y "$TMP/video.mp4"
TOTAL=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$TMP/video.mp4")

# ---- Audio ----
inputs=(); filt=""; n=1; vo_labels=""   # input 0 is the video
while read -r cue start; do
  [[ -z "${cue:-}" || "$cue" == \#* ]] && continue
  f="audio/$cue.wav"; [[ -f "$f" ]] || { echo "  (no $f — skipped)"; continue; }
  inputs+=(-i "$f"); ms=$(awk -v s="$start" 'BEGIN{printf "%d", s*1000}')
  filt+="[$n:a]aformat=sample_rates=48000:channel_layouts=stereo,adelay=${ms}|${ms}[v$n];"
  vo_labels+="[v$n]"; n=$((n+1))
done < vo_cues.txt

bed_labels=""
for stem in music ambience; do
  f="audio/$stem.wav"; [[ -f "$f" ]] || continue
  inputs+=(-i "$f")
  filt+="[$n:a]aformat=sample_rates=48000:channel_layouts=stereo[b$n];"
  bed_labels+="[b$n]"; n=$((n+1))
done

nvo=$(grep -o '\[v' <<<"$vo_labels" | wc -l || true)
nbed=$(grep -o '\[b' <<<"$bed_labels" | wc -l || true)

if (( nvo + nbed == 0 )); then
  echo "No audio found — rendering silent."
  ffmpeg -nostdin -v error -i "$TMP/video.mp4" -f lavfi -i anullsrc=r=48000:cl=stereo -t "$TOTAL" \
    -c:v copy -c:a aac -b:a 192k -shortest -y out/be_nature_ep01.mp4
else
  if (( nvo > 0 )); then
    filt+="${vo_labels}amix=inputs=${nvo}:normalize=0:duration=longest,apad,atrim=0:${TOTAL}[vo];"
  fi
  if (( nbed > 0 )); then
    filt+="${bed_labels}amix=inputs=${nbed}:normalize=0:duration=longest,apad,atrim=0:${TOTAL}[bed];"
  fi
  if (( nvo > 0 && nbed > 0 )); then
    filt+="[vo]asplit=2[vo1][vosc];"
    filt+="[bed][vosc]sidechaincompress=threshold=0.03:ratio=8:attack=30:release=600[ducked];"
    filt+="[vo1][ducked]amix=inputs=2:normalize=0[mix];"
  elif (( nvo > 0 )); then filt+="[vo]anull[mix];"
  else filt+="[bed]anull[mix];"; fi
  filt+="[mix]loudnorm=I=-14:TP=-1.5:LRA=11,afade=t=out:st=$(awk -v t="$TOTAL" 'BEGIN{print t-1.5}'):d=1.5[aout]"

  ffmpeg -nostdin -v error -i "$TMP/video.mp4" "${inputs[@]}" -filter_complex "$filt" \
    -map 0:v -map "[aout]" -c:v copy -c:a aac -b:a 192k -ar 48000 -t "$TOTAL" \
    -movflags +faststart -y out/be_nature_ep01.mp4
fi

echo "Done → out/be_nature_ep01.mp4  (${TOTAL}s, ${W}x${H})"
