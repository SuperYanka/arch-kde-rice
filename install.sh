#!/bin/bash
set -e  # если где-то ошибка — скрипт остановится

echo "Установка конфигов SuperYanka Arch KDE rice..."

# Kitty
mkdir -p ~/.config/kitty
ln -sf $(pwd)/kitty/* ~/.config/kitty/

# Starship
mkdir -p ~/.config
ln -sf $(pwd)/starship/starship.toml ~/.config/starship.toml

# Fastfetch
mkdir -p ~/.config/fastfetch
ln -sf $(pwd)/fastfetch/* ~/.config/fastfetch/

# Zsh
ln -sf $(pwd)/.zshrc ~/.zshrc

# Kvantum (темы)
mkdir -p ~/.config/Kvantum
ln -sf $(pwd)/kvantum/* ~/.config/Kvantum/

# Plasma (цветовые схемы, темы и т.д.)
mkdir -p ~/.local/share/color-schemes
ln -sf $(pwd)/kde/colorschemes/* ~/.local/share/color-schemes/

mkdir -p ~/.local/share/plasma
ln -sf $(pwd)/kde/plasma/* ~/.local/share/plasma/

echo " Установка завершена!"
