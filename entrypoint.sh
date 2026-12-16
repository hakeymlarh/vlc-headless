#!/bin/sh
# Unmute the built-in speaker on the PCH card (by name, so card numbers don't matter)
amixer -c PCH sset Master 100% unmute >/dev/null 2>&1
amixer -c PCH sset Speaker 100% unmute >/dev/null 2>&1
amixer -c PCH sset Headphone 100% unmute >/dev/null 2>&1
amixer -c PCH sset 'Auto-Mute Mode' Disabled >/dev/null 2>&1

exec cvlc --no-video --aout=alsa \
  --intf telnet --telnet-host 0.0.0.0 --telnet-port 4212 \
  --telnet-password "$VLC_PASSWORD" \
  --extraintf http --http-host 0.0.0.0 --http-port 8080 \
  --http-password "$VLC_PASSWORD" \
  $VLC_EXTRA_ARGS
