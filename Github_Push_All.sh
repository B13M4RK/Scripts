#!/bin/bash

# --- 1. SCHULORDNER SICHERN (PUSH) ---
cd ~/Developer/School || exit

# Alte PDFs löschen[cite: 2]
find PDFs/ -type f -name "*.pdf" -delete

# LibreOffice-Dateien als PDF konvertieren[cite: 2]
find . -type f \( -name "*.odt" -o -name "*.ods" -o -name "*.odp" -o -name "*.odg" -o -name "*.odb" -o -name "*.odf" -o -name "*.ott" \) | while read -r FILE; do
    libreoffice --headless --convert-to pdf "$FILE" --outdir "PDFs" 2>/dev/null
done

# Überschüssige PDFs außerhalb des Ordners löschen und .gitkeep setzen[cite: 2]
find . -mindepth 2 -type f -name "*.pdf" ! -path "./PDFs/*" -delete
find . -type d -empty -exec touch {}/.gitkeep \;

# Datum holen[cite: 2]
DATUM=$(date +"%d.%m.%Y - %H:%M Uhr")

# Statistik aktualisieren, falls vorhanden[cite: 2]
if [ -f "stats.sh" ]; then
    bash stats.sh
fi

# Git Commit & Push für School[cite: 2]
git add . 
if ! git diff-index --quiet HEAD -- || [ -n "$(git status --porcelain)" ]; then 
    git commit -m "Automatisches Backup vom $DATUM" 
    git push origin main 
    notify-send "Git Backup" "Schulordner & PDFs erfolgreich gesichert!" -i document-save 
fi


# --- 2. MAGLEV-PROJEKT SICHERN (REINER PUSH) ---
cd ~/Developer/Maglev || exit

git add .
if ! git diff-index --quiet HEAD -- || [ -n "$(git status --porcelain)" ]; then 
    git commit -m "Automatisches Backup vom $DATUM" 
    git push origin main 
    notify-send "Git Backup" "Maglev erfolgreich gesichert!" -i document-save 
fi

cd
