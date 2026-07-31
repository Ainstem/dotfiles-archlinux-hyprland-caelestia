#!/bin/bash

set -e

echo "== Atualizando sistema =="
sudo pacman -Syu --needed

echo "== Instalando pacotes oficiais =="
sudo pacman -S --needed - < packages.txt

echo "== Instalando pacotes AUR =="
if command -v yay &> /dev/null; then
    yay -S --needed - < aur-packages.txt
else
    echo "yay não encontrado. Instale yay e rode novamente para instalar pacotes AUR."
fi

echo "== Criando pastas de configuração =="
mkdir -p ~/.config

echo "== Restaurando Hyprland =="
cp -r hypr ~/.config/

echo "== Restaurando Caelestia =="
cp -r caelestia ~/.config/

echo "== Restaurando Quickshell =="
sudo cp -r quickshell/caelestia /etc/xdg/quickshell/

echo "== Restaurando Waybar =="
cp -r waybar ~/.config/

echo "== Restaurando Starship =="
cp starship.toml ~/.config/

echo "== Restaurando scripts =="
mkdir -p ~/.config/caelestia/scripts
cp scripts/* ~/.config/caelestia/scripts/

echo "== Restaurando Wallpapers =="
mkdir -p ~/Imagens
cp -r Wallpapers ~/Imagens/

echo "Instalação concluída!"
