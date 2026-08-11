#!/bin/bash

# --- 1. SCHULORDNER SICHERN (PUSH) ---
cd ~/Developer/School || exit

find PDFs/ -type f -name "*.pdf" -delete
find . -type f \( -name "*.odt" -o -name "*.ods" -o -name "*.odp" -o -name "*.odg" -o -name "*.odb" -o -name "*.odf" -o -name "*.ott" \) | while read -r FILE; do
    libreoffice --headless --convert-to pdf "$FILE" --outdir "PDFs" 2>/dev/null
done
find . -mindepth 2 -type f -name "*.pdf" ! -path "./PDFs/*" -delete
find . -type d -empty -exec touch {}/.gitkeep \;

DATUM=$(date +"%d.%m.%Y - %H:%M Uhr")

if [ -f "stats.sh" ]; then
    bash stats.sh
fi

git add . 
if ! git diff-index --quiet HEAD -- || [ -n "$(git status --porcelain)" ]; then 
    git commit -m "Automatisches Backup vom $DATUM" 
    git push origin main 
    notify-send "Git Backup" "Schulordner & PDFs gesichert!" -i document-save 
fi


# --- 2. MAGLEV-PROJEKT SICHERN (REINER PUSH) ---
cd ~/Developer/Maglev || exit
git add .
if ! git diff-index --quiet HEAD -- || [ -n "$(git status --porcelain)" ]; then 
    git commit -m "Automatisches Backup vom $DATUM" 
    git push origin main 
    notify-send "Git Backup" "Maglev gesichert!" -i document-save 
fi


# --- 3. SCRIPTS SICHERN (REINER PUSH) ---
cd ~/Scripts || exit
git add .
if ! git diff-index --quiet HEAD -- || [ -n "$(git status --porcelain)" ]; then 
    git commit -m "Automatisches Backup vom $DATUM" 
    git push origin main 
    notify-send "Git Backup" "Scripts gesichert!" -i document-save 
fi

cd
