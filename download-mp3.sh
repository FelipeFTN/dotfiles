#!/usr/bin/env bash

# I just made this script to download youtube
# music videos, since I listen to offline music
# the 'playlister' file is part of this ecosystem.
# By: FelipeFTN

read -r -p "YouTube video ID: " video_id

yt-dlp \
  --extract-audio \
  --audio-format mp3 \
  --audio-quality 0 \
  --embed-metadata \
  --embed-thumbnail \
  --convert-thumbnails jpg \
  -o "%(title)s.%(ext)s" \
  "https://www.youtube.com/watch?v=${video_id}"
