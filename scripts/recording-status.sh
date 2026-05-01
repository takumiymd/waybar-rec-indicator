#!/usr/bin/env bash

if pgrep -x wf-recorder >/dev/null; then
  echo '{"text":"REC","tooltip":"Screen recording is active","class":"recording"}'
else
  echo '{"text":"","tooltip":"","class":"idle"}'
fi
