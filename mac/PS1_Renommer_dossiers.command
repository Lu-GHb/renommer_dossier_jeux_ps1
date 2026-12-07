#!/bin/bash
# Renomme chaque sous-dossier avec le nom exact du fichier .cue qu'il contient.
# A placer a la racine du dossier de jeux, puis double-cliquer (ou lancer dans le Terminal).

cd "$(dirname "$0")" || exit 1
shopt -s nullglob nocaseglob

echo "============================================"
echo " Renommage des dossiers selon le nom du .cue"
echo "============================================"
echo

for dir in */; do
  dir="${dir%/}"
  cue=""

  # Premier fichier .cue du dossier
  for f in "$dir"/*.cue; do
    cue="$(basename "$f")"
    cue="${cue%.*}"
    break
  done

  if [ -z "$cue" ]; then
    echo "[IGNORE]   \"$dir\" : aucun fichier .cue trouve"
    continue
  fi

  if [ "$cue" = "$dir" ]; then
    echo "[OK]       \"$dir\" : deja correct"
    continue
  fi

  # Un autre dossier porte deja ce nom ?
  if [ -e "$cue" ] && ! [ "$cue" -ef "$dir" ]; then
    echo "[CONFLIT]  \"$dir\" : \"$cue\" existe deja"
    continue
  fi

  # Meme dossier, seule la casse differe (macOS ignore la casse) : passage par un nom temporaire
  if [ -e "$cue" ] && [ "$cue" -ef "$dir" ]; then
    tmp="$dir.__tmp_rename__"
    if mv -- "$dir" "$tmp" && mv -- "$tmp" "$cue"; then
      echo "[RENOMME]  \"$dir\" => \"$cue\""
    else
      echo "[ERREUR]   \"$dir\" : renommage impossible"
    fi
    continue
  fi

  if mv -- "$dir" "$cue"; then
    echo "[RENOMME]  \"$dir\" => \"$cue\""
  else
    echo "[ERREUR]   \"$dir\" : renommage impossible"
  fi
done

echo
echo "Termine."
read -n 1 -s -r -p "Appuyez sur une touche pour fermer..."
echo
