#!/bin/sh

# class, title = "YouTube Music"
# out='$(hyprctl clients | grep -q "$1")'
if !(hyprctl clients | grep -q "$1") ; then
  notify-send "starting $1"
  name=""
  case $1 in
    "yt-music")
      name="youtube-music"
      ;;
    "anytype")
      name="anytype"
      ;;
    "discord")
      name="vesktop" 
      ;;
    "supProd")
      name="super-productivity"
  esac
  hyprctl dispatch "hl.dsp.exec_cmd('$name')"

else
  notify-send "focusing $1"
fi
hyprctl dispatch "hl.dsp.focus({workspace='name:$1'})"
