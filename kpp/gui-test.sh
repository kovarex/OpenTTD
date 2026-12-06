#!/bin/bash
# The game's GUI, clicked through on Linux: a build of the game on a virtual X display (Xvfb, 1000x700) starts a new game
# (seed 1), opens each of its main toolbar's menus and the first item of each (the window or tool it opens:
# kpp/gui-clicks.txt, which kpp/gui-windows/ clicks on Windows too), and quits through its Exit dialog (ctrl+q, then
# Enter). It must not die on any of them and must end with exit status 0. Every step's screen is kept
# (WORKDIR/gui-NAME/NN-what.png, at half size). Found kovarex/kpp#206: the Stations, Finances, Company and vehicle list
# menus ended the game without a word (a template's `this->TBase::Height()` called itself), which no test clicked.
# usage: kpp/gui-test.sh BINARY WORKDIR NAME
#   BINARY: the game (bin/openttd-debug, bin/openttd: run where it is, beside its data files).
#   OPENGFX: a folder whose contents go into the game's baseset/ (OpenGFX: its .tar, or its folder as Ubuntu's
#   openttd-opengfx installs it, /usr/share/games/openttd/baseset).
#   Needs Xvfb, xdotool, xwd and ImageMagick's convert. The game's personal folder is WORKDIR/home-gui-NAME (its config:
#   no network survey question, no rivers), its output WORKDIR/gui-NAME.log.
# Prints one line, the result; the exit status is 0 when the game lived through every step and ended with 0.
set -uo pipefail
[ $# -eq 3 ] || { echo "usage: kpp/gui-test.sh BINARY WORKDIR NAME"; exit 2; }
BINARY=$(realpath "$1"); W=$(realpath -m "$2"); NAME=$3
HERE=$(cd "$(dirname "$0")" && pwd)
: "${OPENGFX:?OPENGFX names a folder with OpenGFX}"
D=$W/gui-$NAME; H=$W/home-gui-$NAME; personal=$H/.local/share/openttd; LOG=$W/gui-$NAME.log
rm -rf "$D" "$H"; mkdir -p "$D" "$personal/baseset"
cp -r "$OPENGFX"/. "$personal/baseset/"
printf '[network]\nparticipate_survey = no\n[game_creation]\namount_of_rivers = 0\n' > "$personal/openttd.cfg"

# A display of its own: Xvfb picks a free number and writes it to the pipe (-displayfd).
exec 3< <(Xvfb -displayfd 1 -screen 0 1000x700x24 -nolisten tcp 2> "$W/gui-$NAME-xvfb.log")
xvfb=$!
read -r -t 30 number <&3 || { echo "gui-test $NAME: Xvfb did not start ($W/gui-$NAME-xvfb.log)"; exit 1; }
export DISPLAY=:$number
game=
cleanup() { [ -z "$game" ] || kill "$game" 2> /dev/null; kill "$xvfb" 2> /dev/null; }
trap cleanup EXIT

step=0
shot() { step=$((step + 1)); xwd -root -silent | convert xwd:- -resize 50% "png:$D/$(printf '%02d' $step)-$1.png"; }
click() { xdotool mousemove "$1" "$2" sleep 0.2 click 1; }
alive() { kill -0 "$game" 2> /dev/null; }
ended() {
  wait "$game"
  local status=$?
  echo "gui-test $NAME: the game died $1, exit status $status (signal $((status > 128 ? status - 128 : 0)); $LOG, $D)"
  tail -n 5 "$LOG"
  exit 1
}

# The game, a new one at once (-g): it runs from its folder, as from a release's.
(cd "$(dirname "$BINARY")" && exec env -u XDG_DATA_HOME -u XDG_CONFIG_HOME -u XDG_CACHE_HOME HOME="$H" \
  SDL_VIDEO_DRIVER=x11 SDL_AUDIO_DRIVER=dummy "$BINARY" -x -g -G 1 -r 1000x700) > "$LOG" 2>&1 < /dev/null &
game=$!
# (its window, then the world generated: 60 s at most, then 15 s more for the first frames)
xdotool search --sync --onlyvisible --name '^OpenTTD' > /dev/null 2>&1 &
search=$!
for ((i = 0; i < 120; ++i)); do
  kill -0 "$search" 2> /dev/null || break
  alive || { kill "$search" 2> /dev/null; ended "as it started"; }
  sleep 0.5
done
kill "$search" 2> /dev/null && { echo "gui-test $NAME: no OpenTTD window in 60 s"; exit 1; }
sleep 15
alive || ended "as the world was generated"
xdotool key Escape sleep 0.3 key Delete sleep 0.5
shot started

# The main toolbar's menus (kpp/gui-clicks.txt: a button, then its menu's first item).
menus=0
while read -r what bx by ix iy <&4; do
  case $what in ''|'#'*) continue ;; esac
  click "$bx" "$by"; sleep 1
  alive || ended "at the $what menu"
  click "$ix" "$iy"; sleep 1.5
  alive || ended "at the $what menu's first item"
  shot "$what"
  menus=$((menus + 1))
  # (Escape leaves an edit box, the save dialog's; Delete closes every window but the toolbars)
  xdotool key Escape sleep 0.3 key Delete sleep 0.5
done 4< "$HERE/gui-clicks.txt"
[ "$menus" -gt 0 ] || { echo "gui-test $NAME: kpp/gui-clicks.txt names no menu"; exit 1; }

# Exit: ctrl+q asks, Enter is its dialog's Yes.
xdotool key ctrl+q; sleep 1.5
alive || ended "at ctrl+q"
shot exit
xdotool key Return
for ((i = 0; i < 60; ++i)); do alive || break; sleep 0.5; done
if alive; then
  shot not-ended
  echo "gui-test $NAME: the game did not end in 30 s after Enter in its Exit dialog ($D)"
  exit 1
fi
wait "$game"
status=$?
if [ "$status" -ne 0 ]; then
  echo "gui-test $NAME: the game ended with exit status $status after Enter in its Exit dialog ($LOG)"
  exit 1
fi
echo "gui-test $NAME: $menus toolbar menus and their first items opened, the game quit by its Exit dialog, exit 0 ($step screens in $D)"
