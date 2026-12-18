#!/bin/sh
# Surveille Task Manager toutes les 5 secondes :
# disponibilité (code de réponse) et latence (temps de réponse).
# Arrêt : Ctrl + C
FORMAT="code %{http_code} %{time_total} s\n"
while true; do
 printf "%s " "$(date +%H:%M:%S)"
 curl -s -o /dev/null -w "$FORMAT" http://localhost:8080
 sleep 5
done