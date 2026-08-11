#!/bin/bash

# 1. Schulordner aktualisieren
cd ~/Developer/School || exit
git pull
notify-send "Git Pull" "Developer/School wurde erfolgreich aktualisiert!"

# 2. Maglev-Projekt aktualisieren
cd ~/Developer/Maglev || exit
git pull origin main
notify-send "Git Pull" "Maglev wurde erfolgreich aktualisiert!"

# 3. Scripts-Ordner aktualisieren
cd ~/Scripts || exit
git pull origin main
notify-send "Git Pull" "Scripts wurden erfolgreich aktualisiert!"

cd
