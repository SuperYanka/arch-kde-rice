<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&height=200&section=header&text=SuperYanka%20Rice&fontSize=50&animation=fadeIn&fontAlignY=30&desc=Arch%20Linux%20KDE%20X11&descAlignY=50&descAlign=50&descSize=25"/>
</p>


<p align="center">
  <img src="https://img.shields.io/badge/OS-Arch_Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white" alt="Arch Linux"/>
  <img src="https://img.shields.io/badge/DE-KDE_Plasma_6-1D99F3?style=for-the-badge&logo=kde&logoColor=white" alt="KDE Plasma"/>
  <img src="https://img.shields.io/badge/WM-KWin_(X11)-blueviolet?style=for-the-badge&logo=windowsterminal&logoColor=white" alt="KWin"/>
  <img src="https://img.shields.io/badge/Shell-zsh_5.9-FFD700?style=for-the-badge&logo=gnu-bash&logoColor=black" alt="zsh"/>
  <img src="https://img.shields.io/badge/Terminal-Kitty_0.42.2-5FD0B5?style=for-the-badge&logo=kitty&logoColor=black" alt="Kitty"/>
  <img src="https://img.shields.io/badge/Prompt-Starship-FF00A0?style=for-the-badge&logo=starship&logoColor=white" alt="Starship"/>
  <img src="https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge" alt="MIT License"/>
  <img src="https://img.shields.io/badge/Artwork-CC_BY--NC_4.0-purple?style=for-the-badge" alt="CC BY-NC 4.0"/>
</p>

---

Arch Linux + **KDE Plasma (X11)** + **Kitty** + **Zsh** + **Starship** in a cyberpunk style.  
Minimal, readable, with neon accents.

<p align="center">
  <img src="screenshots/desktop.png" alt="Desktop preview" width="800">
</p>

## ✨ Features ✨

- 🖥️ **KDE Plasma 6.4.4 / KWin (X11)**
- 🐈 **Kitty 0.42.2** + **Starship** (preconfigured)
- 🐚 **zsh 5.9** with aliases and functions
- ⚡ **Fastfetch** with a custom logo (hand-drawn artwork)
- 🎨 Kvantum + Plasma color schemes
- 🖌️ Theme: [Moe](http://store.kde.org/p/1284575)
- 🔤 **System Font**: Spleen 8x16 (12pt, Medium) — *do not change*
- 🎨 **Cyberpunk Palette**:  
  `#00FFE0` · `#00F7FF` · `#65CBFF` · `#FF99CB` · `#FF4DA5` · `#D57FFF`

## Environment

- **OS:** Arch Linux x86_64  
- **Kernel:** Linux 6.16.3-arch1-1  
- **CPU:** AMD Ryzen 5 4600H  
- **GPU:** AMD Radeon Vega Series (integrated)  
- **Memory:** 15.04 GiB  
- **Disk:** 467 GiB · ext4  
- **Swap:** disabled  

![Apps](screenshots/kitty_console.png)

##  Repository Structure 

📂
arch-kde-rice/

├── .zshrc

├── install.sh

├── kitty/

│ └── kitty.conf

├── starship/

│ └── starship.toml

├── fastfetch/

│ ├── config.jsonc

│ └── logo.png # custom logo (artwork)

├── kvantum/ # ~/.config/Kvantum/*

├── kde/

│ ├── colorschemes/ # ~/.local/share/color-schemes/*

│ └── plasma/ # ~/.local/share/plasma/*

└── screenshots/

├── desktop.png

└── kitty_console.png


> In `fastfetch/config.jsonc`, make sure the path to the logo is **relative**:  
> `"logo": { "source": "logo.png" }`

##  Installation

> The script creates required directories and sets up **symbolic links** to the files in this repository.

```bash
git clone https://github.com/SuperYanka/arch-kde-rice.git
cd arch-kde-ri ce
chmod +x install.sh
./install.sh
```

## 📜 License
- Code and configs: [MIT License](./LICENSE)
- Artwork (screenshots, `fastfetch/logo.png`): [CC BY-NC 4.0](./LICENSE-art.md)


***

##  💜 Aesthetic 💜

<p align="center">
  <img src="screenshots/arch_socks.jpg" alt="Arch + fishnets aesthetic" width="600">
</p>
