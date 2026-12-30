#!/bin/bash
# Bygger 2x2-rutenett på arbeidsflate M:
#   Messages | Discord
#   WhatsApp | Spotify
# Apper som ikke kjører hoppes over.
# Kjøres fra service-modus: ⌥⇧Enter, deretter G.

A=/opt/homebrew/bin/aerospace

wid() { "$A" list-windows --workspace m --app-bundle-id "$1" --format '%{window-id}' | head -1; }

"$A" flatten-workspace-tree --workspace m

forste=$(wid com.apple.MobileSMS)
[ -n "$forste" ] && "$A" layout --window-id "$forste" tiles horizontal 2>/dev/null

# Flytter appene helt til venstre i omvendt rekkefølge, så de ender opp i riktig rekkefølge
for app in com.spotify.client com.hnc.Discord net.whatsapp.WhatsApp com.apple.MobileSMS; do
  id=$(wid "$app")
  [ -z "$id" ] && continue
  for _ in 1 2 3 4; do "$A" move --window-id "$id" --boundaries-action stop left >/dev/null 2>&1; done
done

whatsapp=$(wid net.whatsapp.WhatsApp)
[ -n "$whatsapp" ] && [ -n "$forste" ] && "$A" join-with --window-id "$whatsapp" left

spotify=$(wid com.spotify.client)
[ -n "$spotify" ] && [ -n "$(wid com.hnc.Discord)" ] && "$A" join-with --window-id "$spotify" left

exit 0
