#!/usr/bin/env bash
# Workspace indicator driven by AeroSpace.
#   $1 = workspace id
#   $FOCUSED_WORKSPACE = currently focused workspace (from AeroSpace trigger)
#
# Hidden workspaces (no windows) aren't shown; utility-only floating windows
# (VoiceOS panels, Raycast settings, etc.) don't create a visible workspace
# unless you're actually on it.

source "$CONFIG_DIR/colors.sh"

SID="$1"

exists="$(aerospace list-workspaces --all 2>/dev/null | grep -qx "$SID" && echo yes || echo no)"

# Show if the workspace exists and either has tiled windows or is focused.
show="$exists"
if [ "$exists" = "yes" ] && [ "$SID" != "$FOCUSED_WORKSPACE" ]; then
  tiled="$(aerospace list-windows --workspace "$SID" --format '%{window-layout}' 2>/dev/null | grep -v -x 'floating' | head -1)"
  [ -z "$tiled" ] && show="no"
fi
if [ "$SID" = "$FOCUSED_WORKSPACE" ]; then
  show="yes"
fi

if [ "$show" != "yes" ]; then
  sketchybar --set "$NAME" drawing=off
  exit 0
fi

# App icons for windows on this workspace (same icon set as old spaces strip)
apps="$(aerospace list-windows --workspace "$SID" --format '%{app-name}' 2>/dev/null | sort -u)"
icon_strip=" "
if [ -n "$apps" ]; then
  while IFS= read -r app; do
    [ -z "$app" ] && continue
    icon_strip+=" $($CONFIG_DIR/plugins/icon_map_fn.sh "$app")"
  done <<< "$apps"
else
  icon_strip=" —"
fi

if [ "$SID" = "$FOCUSED_WORKSPACE" ]; then
  sketchybar --set "$NAME" drawing=on \
                          background.drawing=on \
                          background.color=$ACCENT_COLOR \
                          label="$icon_strip" \
                          label.color=$BAR_COLOR \
                          icon.color=$BAR_COLOR
else
  sketchybar --set "$NAME" drawing=on \
                          background.drawing=off \
                          label="$icon_strip" \
                          label.color=$ACCENT_COLOR \
                          icon.color=$ACCENT_COLOR
fi
