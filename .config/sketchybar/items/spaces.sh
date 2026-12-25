#!/bin/bash

# AeroSpace workspaces (replaces the old native Mission Control spaces strip).
sketchybar --add event aerospace_workspace_change

SPACE_SIDS=(1 2 3 4 5 6 7 8)

for sid in "${SPACE_SIDS[@]}"
do
  sketchybar --add item space.$sid left                                 \
             --subscribe space.$sid aerospace_workspace_change          \
             --set space.$sid icon=$sid                                 \
                              label=" —"                                \
                              label.font="sketchybar-app-font:Regular:16.0" \
                              label.padding_right=20                    \
                              label.y_offset=-1                         \
                              background.drawing=off                    \
                              script="$PLUGIN_DIR/aerospace.sh $sid"    \
                              click_script="aerospace workspace $sid"
done

sketchybar --add item space_separator left                             \
           --set space_separator icon="􀆊"                                \
                                 icon.color=$ACCENT_COLOR \
                                 icon.padding_left=4                   \
                                 label.drawing=off                     \
                                 background.drawing=off
