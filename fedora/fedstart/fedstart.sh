#!/bin/bash
set -e # If a command fails, the script stops.

# ================================
# 1. Remove Default Apps
# ================================
echo "Removing packages..."
sudo dnf remove 'libreoffice*' -y || echo "libreoffice not found, skipping."
# sudo dnf remove firefox -y

# ================================
# 2. Update System
# ================================
echo "Updating system..."
sudo dnf upgrade --refresh -y

# ================================
# 3. Repositories (RPM Fusion)
# ================================
echo "Enabling RPM Fusion..."
sudo dnf install -y \
    "https://download0.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm" \
    "https://download0.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm"

# ================================
# 4. Drivers (NVIDIA)
# ================================
if lspci | grep -qi nvidia; then
    echo "Installing NVIDIA drivers..."
    sudo dnf install -y gcc automake
    sudo dnf install -y akmod-nvidia
    sudo dnf install -y xorg-x11-drv-nvidia-cuda
    sudo akmods
    sudo dracut -f
else
    echo "No NVIDIA GPU detected, skipping."
fi

# ================================
# 5. Development Tools
# ================================
echo "Installing development tools..."

## Visual Studio Code
echo "Installing Visual Studio Code..."
sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\nautorefresh=1\ntype=rpm-md\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" | sudo tee /etc/yum.repos.d/vscode.repo > /dev/null
sudo dnf install -y code

## Development Packages
echo "Installing development packages..."
sudo dnf group install -y "development-tools"

packages=(
  gcc-c++
  cmake
  gdb
  git
  gh
  clang-tools-extra
)
sudo dnf install -y "${packages[@]}"
## VirtualBox
echo "Installing VirtualBox..."
sudo dnf install -y kernel-devel kernel-headers dkms elfutils-libelf-devel qt5-qtx11extras
sudo dnf install -y VirtualBox
sudo usermod -aG vboxusers "$USER"

# ================================
# 6. System Tools
# ================================
echo "Installing tools..."
packages=(
    keepassxc
    gthumb
    flameshot
    # zsh
    # perl-Image-ExifTool
    mat2
    fzf
    eza
    du
    dialect
    zoxide
    bat
    fastfetch
    duf
    tldr
    gnome-tweaks
)
sudo dnf install -y "${packages[@]}"
curl -sS https://starship.rs/install.sh | sh

# ================================
# 7. Media
# ================================
echo "Installing media packages..."
sudo dnf group install -y multimedia
sudo dnf install -y vlc vlc-plugins-all

# ================================
# 8. Browsers
# ================================
echo "Installing browsers..."
sudo dnf install -y dnf-plugins-core

### Brave Origin
sudo dnf config-manager addrepo --overwrite --from-repofile=https://brave-browser-rpm-release.s3.brave.com/brave-browser.repo
sudo dnf install -y brave-origin

### Mullvad Browser (this repo is also used by Mullvad VPN)
sudo dnf config-manager addrepo --overwrite --from-repofile=https://repository.mullvad.net/rpm/stable/mullvad.repo
sudo dnf install -y mullvad-browser

### LibreWolf
# sudo dnf config-manager addrepo --overwrite --from-repofile=https://repo.librewolf.net/librewolf.repo
# sudo dnf install -y librewolf

# ================================
# 9. VPN
# ================================
# sudo dnf install -y mullvad-vpn

# ================================
# 10. Flatpak Apps
# ================================
flatpak_install() {
echo "Installing Flatpak applications..."
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install -y flathub org.onlyoffice.desktopeditors
flatpak install -y flathub md.obsidian.Obsidian
flatpak install -y flathub com.ticktick.TickTick
flatpak install -y flathub com.github.zocker_160.SyncThingy
#flatpak install -y flathub org.signal.Signal
# flatpak install -y flathub com.mattjakeman.ExtensionManager
# flatpak install -y flathub app.drey.Dialect
# flatpak install -y flathub dev.ters.LocalTranslate
# flatpak install -y flathub com.discordapp.Discord
# flatpak install -y flathub org.standardnotes.standardnotes
# flatpak install -y flathub io.gitlab.librewolf-community
# flatpak install -y flathub org.chromium.Chromium
flatpak update -y
}
flatpak_install

# ================================
# 11. Fonts
# ================================
echo "Installing fonts..."
#sudo dnf install -y jetbrains-mono-fonts
# sudo dnf install -y google-noto-fonts-all

echo "Installing Fira font..."
mkdir -p /home/mo/.local/share/fonts/fira-fonts
curl -L -O https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/FiraMono.zip
unzip FiraMono.zip -d /home/mo/.local/share/fonts/fira-fonts
rm FiraMono.zip

sudo fc-cache -f -v

# ================================
# 12. Preferences
# ================================
# echo "Setting zsh as default shell..."
# sudo chsh -s "$(which zsh)" "$USER"

# ================================
# 13. Cleanup
# ================================
echo "Cleaning up..."
sudo dnf autoremove -y

echo "Setup complete! Please reboot."
