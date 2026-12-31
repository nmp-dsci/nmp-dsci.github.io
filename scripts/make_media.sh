#!/usr/bin/env bash
# Cut the site's tile images, loops and stills from footage and screenshots that
# already exist in the repos. Nothing here is generated to stand in for a result:
# each output is a crop, a re-encode or a montage of a real frame, and the line
# that makes it names where that frame came from (DESIGN.md, the generated-media rule).
#
#   bash scripts/make_media.sh          # needs ffmpeg and ImageMagick 7 (magick)
#
# Sources outside this repo are read from the sibling checkouts. Private repos
# give UI stills and finished films only: no code, no keys, no voices (the cloned
# voice in reels-agent e05/e06 is never used; the silent cuts are).
# Budgets (DESIGN.md, motion rule): a loop ≤ 1.5 MB, a still ≤ 250 KB, no audio track.
set -euo pipefail
cd "$(dirname "$0")/.."
SIB=..
OUT=assets/media
mkdir -p "$OUT/tiles" "$OUT/reel" "$OUT/a01"
BG='#0B0D0C'   # --bg, dark theme: the gutter colour between montage panels

webp() { magick "$1" "${@:3}" -strip -quality 80 -define webp:method=6 "$2"; echo "  $2  $(du -k "$2" | cut -f1) KB"; }
loop() { # src start dur filter out
  ffmpeg -v error -y -ss "$2" -t "$3" -i "$1" -an -vf "$4,format=yuv420p" \
    -c:v libx264 -profile:v main -preset slow -crf 30 -movflags +faststart "$5"
  echo "  $5  $(du -k "$5" | cut -f1) KB"
}
poster() { # src at filter out
  ffmpeg -v error -y -ss "$2" -i "$1" -frames:v 1 -vf "$3" -f image2pipe -vcodec png - \
    | magick - -strip -quality 78 -define webp:method=6 "$4"
  echo "  $4  $(du -k "$4" | cut -f1) KB"
}

echo "tiles"
# Data Pilot · the deployed landing page (assets/img/data-pilot/demo-landing.png, captured before the pause)
webp assets/img/data-pilot/demo-landing.png "$OUT/tiles/data-pilot.webp" -resize 1200x
# Transcript RAG · the deployed scoreboard (assets/img/transcript-rag/demo-scoreboard.png); private repo, UI only
webp assets/img/transcript-rag/demo-scoreboard.png "$OUT/tiles/transcript-rag.webp" -crop 980x560+210+0 +repage -resize 900x
# DataAgentBench · the golden editor, agent SQL beside the hand-written golden (DataAgentBench/.lavish/s07_5_golden_editor.png)
webp "$SIB/DataAgentBench/.lavish/s07_5_golden_editor.png" "$OUT/tiles/dataagentbench.webp" -resize 1000x
# tau2-loop · the Agent tab replaying a failed airline task (tau2-loop/.lavish/s06_13-dark.png)
webp "$SIB/tau2-loop/.lavish/s06_13-dark.png" "$OUT/tiles/tau2.webp" -crop 1920x900+0+0 +repage -resize 1400x
# The Night Post · reels-agent e06, the silent cut: 20 pictures painted by Qwen-Image on the Mac, moved by Remotion
E06="$SIB/reels-agent/experiments/e06-night-post/out/film-silent.mp4"
loop   "$E06" 0 8 "crop=1080:1350:0:450,scale=480:600:flags=lanczos,fps=24" "$OUT/tiles/night-post.mp4"
poster "$E06" 0.9 "crop=1080:1350:0:450,scale=480:600:flags=lanczos" "$OUT/tiles/night-post.webp"
# The s53 explainer · reels-agent e04, made by a coding agent in Remotion from data-qa-agent's production review
E04="$SIB/reels-agent/experiments/e04-explain-s53/out/film.mp4"
loop   "$E04" 4.5 7 "scale=640:360:flags=lanczos,fps=24" "$OUT/tiles/explainer.mp4"
poster "$E04" 10 "scale=640:360:flags=lanczos" "$OUT/tiles/explainer.webp"

echo "reel"
# The fallback still for the showreel slot: a deployed build beside a film the Mac painted.
#   left  · the Data Pilot landing page (assets/img/data-pilot/demo-landing.png)
#   right · The Night Post, reels-agent e06's silent cut, the title frame (the tile poster above)
TMP=$(mktemp -d)
magick assets/img/data-pilot/demo-landing.png -resize x900 -gravity center -crop 1374x900+0+0 +repage "$TMP/a.png"
ffmpeg -v error -y -ss 0.9 -i "$E06" -frames:v 1 -vf "crop=1080:1350:0:450,scale=720:900:flags=lanczos" "$TMP/b.png"
magick -size 2100x900 "xc:$BG" \
  "$TMP/a.png" -geometry +0+0 -composite \
  "$TMP/b.png" -geometry +1380+0 -composite \
  -resize 1680x "$TMP/reel.png"
webp "$TMP/reel.png" "$OUT/reel/still.webp"
rm -rf "$TMP"

echo "a01"
# The v4 four-agent pipeline traced in MLflow (assets/img/convfinqa/mlflow-challenger-trace.jpg)
webp assets/img/convfinqa/mlflow-challenger-trace.jpg "$OUT/a01/trace.webp" -crop 1220x523+0+40 +repage

echo "articles"
mkdir -p "$OUT/art"
# A12 · a channel agent declining a question its channels do not cover (transcript-rag-agent/.lavish/s33_shots/06_declined.png);
#       private repo, UI only; cropped below the channel picker so no channel is named
webp "$SIB/transcript-rag-agent/.lavish/s33_shots/06_declined.png" "$OUT/art/channel-declined.webp" -crop 1380x776+0+1249 +repage -resize 1200x
# A12 · a grounded answer with its citation chips (transcript-rag-agent/.lavish/s33_shots/05_followup.png);
#       cropped below the channel chip, so the channel is not named
webp "$SIB/transcript-rag-agent/.lavish/s33_shots/05_followup.png" "$OUT/art/channel-answer.webp" -crop 1380x776+0+282 +repage -resize 1200x
# A15 · Data Pilot declining a question its marts cannot answer, with the four SQL checks (assets/img/data-pilot/chat-report-dark.png)
webp assets/img/data-pilot/chat-report-dark.png "$OUT/art/data-pilot-chat.webp" -resize 1200x
# A17 · DbGate on the central Postgres: one database per project (nmp-central-ai/.lavish/s02_dbgate-trial.jpg)
webp "$SIB/nmp-central-ai/.lavish/s02_dbgate-trial.jpg" "$OUT/art/dbgate.webp" -resize 1200x
# A18 · the gateway playground: capacity bars and the video page (nmp-ai-gateway/.lavish/s24_media/montage.webp); private repo, UI only
webp "$SIB/nmp-ai-gateway/.lavish/s24_media/montage.webp" "$OUT/art/gateway.webp" -crop 1300x700+0+0 +repage -resize 1200x
