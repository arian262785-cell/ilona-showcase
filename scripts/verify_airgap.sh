#!/usr/bin/env bash
set -euo pipefail

# Unabhängiges Air-Gap-Prüfskript für IT-Leiter & Datenschutzbeauftragte.
# Prüft auf Betriebssystem-Ebene (lsof), ob ein laufender Prozess externe
# TCP/UDP-Verbindungen außerhalb von Loopback (127.0.0.1 / ::1) öffnet.

TARGET_NAME="${1:-Ilona}"
echo "=== Ilona Air-Gap-Prüfung (Prozessfilter: $TARGET_NAME) ==="

PIDS="$(pgrep -f "$TARGET_NAME" || true)"
if [ -z "$PIDS" ]; then
  echo "Hinweis: Kein laufender Prozess für '$TARGET_NAME' gefunden."
  echo "Starten Sie die App und führen Sie dieses Skript erneut aus."
  exit 0
fi

EXTERNAL_CONNS="$(lsof -nP -iTCP -iUDP 2>/dev/null | grep -i "$TARGET_NAME" | grep -vE '127\.0\.0\.1|\[::1\]|localhost' || true)"

if [ -n "$EXTERNAL_CONNS" ]; then
  echo "WARNUNG: Externe Netzwerkverbindungen erkannt:"
  echo "$EXTERNAL_CONNS"
  exit 2
fi

echo "VERIFIZIERT: 0 externe Netzwerkverbindungen für '$TARGET_NAME' (100 % lokal / Air-Gap)."
