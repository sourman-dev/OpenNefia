#!/bin/bash
# PortMaster launcher for OpenNefia (XF40H / ArkOS4Clone, LÖVE 11.5)

XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -z "${controlfolder:-}" ]; then
  if [ -d "/opt/system/Tools/PortMaster/" ]; then
    controlfolder="/opt/system/Tools/PortMaster"
  elif [ -d "/opt/tools/PortMaster/" ]; then
    controlfolder="/opt/tools/PortMaster"
  elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
    controlfolder="$XDG_DATA_HOME/PortMaster"
  else
    controlfolder="/roms/ports/PortMaster"
  fi
fi

if [ -f "$controlfolder/control.txt" ]; then
  source "$controlfolder/control.txt"
fi

if [ -n "${CFW_NAME:-}" ] && [ -f "$controlfolder/mod_${CFW_NAME}.txt" ]; then
  source "$controlfolder/mod_${CFW_NAME}.txt"
fi

if command -v get_controls >/dev/null 2>&1; then
  get_controls
fi

if [ -n "${directory:-}" ] && [ -d "/$directory/ports/opennefia" ]; then
  GAMEDIR="/$directory/ports/opennefia"
else
  GAMEDIR="$(cd "$(dirname "$0")" && pwd)/opennefia"
fi

mkdir -p "$GAMEDIR/savedata"
export PORTMASTER=1
export XDG_DATA_HOME="$GAMEDIR/savedata"
export XDG_CONFIG_HOME="$GAMEDIR/savedata"
export SDL_GAMECONTROLLERCONFIG="${sdl_controllerconfig:-$SDL_GAMECONTROLLERCONFIG}"

LOGFILE="$GAMEDIR/log.txt"
: > "$LOGFILE"

cd "$GAMEDIR" || {
  echo "[OpenNefia] Failed to enter GAMEDIR: $GAMEDIR" >> "$LOGFILE"
  exit 1
}

# Official PortMaster LÖVE 11.5 shared runtime hook (exports LOVE_RUN and LOVE_BINARY)
LOVE_RUNTIME_TXT="$controlfolder/runtimes/love_11.5/love.txt"
if [ -f "$LOVE_RUNTIME_TXT" ]; then
  source "$LOVE_RUNTIME_TXT"
fi

if [ -n "${GPTOKEYB:-}" ] && [ -f "$GAMEDIR/opennefia.gptk" ]; then
  $GPTOKEYB "love" -c "$GAMEDIR/opennefia.gptk" &
fi

if [ -n "${LOVE_BINARY:-}" ] && command -v pm_platform_helper >/dev/null 2>&1; then
  pm_platform_helper "$LOVE_BINARY" >/dev/null 2>&1
fi

EXIT_CODE=1
cd "$GAMEDIR/gamedata" || {
  echo "[OpenNefia] Failed to enter gamedata dir: $GAMEDIR/gamedata" >> "$LOGFILE"
  exit 1
}

if [ -n "${LOVE_RUN:-}" ]; then
  echo "[OpenNefia] Starting via PortMaster LOVE_RUN ($GAMEDIR/gamedata)" >> "$LOGFILE"
  $LOVE_RUN . >> "$LOGFILE" 2>&1
  EXIT_CODE=$?
elif command -v love >/dev/null 2>&1; then
  LOVE_FALLBACK="$(command -v love)"
  if command -v pm_platform_helper >/dev/null 2>&1; then
    pm_platform_helper "$LOVE_FALLBACK" >/dev/null 2>&1
  fi
  echo "[OpenNefia] Starting via system love fallback: $LOVE_FALLBACK ($GAMEDIR/gamedata)" >> "$LOGFILE"
  "$LOVE_FALLBACK" . >> "$LOGFILE" 2>&1
  EXIT_CODE=$?
else
  echo "[OpenNefia] ERROR: LÖVE 11.5 shared runtime ($LOVE_RUNTIME_TXT) not found." >> "$LOGFILE"
  EXIT_CODE=1
fi

if command -v pm_finish >/dev/null 2>&1; then
  pm_finish
fi

exit "$EXIT_CODE"
