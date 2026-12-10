#!/bin/bash
set -e # If an command fails, the script stops.

# ---- Remove Default Apps ----
echo "Removing packages..."
sudo dnf remove 'libreoffice*' -y || echo "libreoffice not found, skipping."
# sudo dnf remove firefox -y

# ---- Update System  ----
echo "Updating system..."
sudo dnf upgrade --refresh -y

# ---- Nvidia Drivers ----

if lspci | grep -qi nvidia; then
    echo "Installing NVIDIA drivers..."
    sudo dnf install \
    https://download0.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm \
    https://download0.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm -y
    sudo dnf install gcc automake -y
    sudo dnf install akmod-nvidia -y
    sudo dnf install xorg-x11-drv-nvidia-cuda -y
    sudo akmods
    sudo dracut -f
    
else
    echo "No NVIDIA GPU detected, skipping."
fi


# ---- Development Tools ----
echo "Installing development tools..."

## Visual Studio Code
echo "Installing Visual Studio Code..."

sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\nautorefresh=1\ntype=rpm-md\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" | sudo tee /etc/yum.repos.d/vscode.repo > /dev/null
sudo dnf install -y code

## Development Packages
echo "Installing development packages..."

sudo dnf group install -y "development-tools"
sudo dnf install -y \
gcc-c++ \
cmake \
ninja-build \
gdb \
git \
gh \
clang-tools-extra

# ---- Packages & Programs ----
echo "Installing applications..."

packages=(
 keepassxc
  gthumb
  flameshot
  # zsh
  # perl-Image-ExifTool
  mat2
  fzf
  eza
  gnome-tweaks
	)
	sudo dnf install -y "{packages[@]}"
## Media
echo "Installing media packages..."
sudo dnf group install multimedia -y
sudo dnf install vlc vlc-plugins-all

curl -sS https://starship.rs/install.sh | sh

## Browsers
echo "Installing browsers..."
### Brave Origin
sudo dnf install dnf-plugins-core -y
sudo dnf config-manager addrepo --from-repofile=https://brave-browser-rpm-release.s3.brave.com/brave-browser.repo -y
sudo dnf install brave-origin -y

### Mullvad Browser
sudo dnf config-manager addrepo --from-repofile=https://repository.mullvad.net/rpm/stable/mullvad.repo
sudo dnf install -y mullvad-browser

### LibreWolf
#sudo dnf config-manager addrepo --from-repofile=https://repo.librewolf.net/librewolf.repo
#sudo dnf install librewolf

## Mullvad VPN
#sudo dnf config-manager addrepo --from-repofile=https://repository.mullvad.net/rpm/stable/mullvad.repo -y
#sudo dnf install mullvad-vpn -y

## VirtualBox
sudo dnf install kernel-devel kernel-headers dkms elfutils-libelf-devel qt5-qtx11extras -y
sudo dnf install VirtualBox -y
sudo usermod -aG vboxusers $USER

## Flatpak Apps
echo "Installing Flatpak applications..."
# flatpak install flathub com.mattjakeman.ExtensionManager -y
flatpak install flathub md.obsidian.Obsidian -y
flatpak install flathub org.signal.Signal -y
#flatpak install flathub app.drey.Dialect -y
#flatpak install flathub dev.ters.LocalTranslate -y
#flatpak install flathub com.discordapp.Discord -y
flatpak install flathub com.ticktick.TickTick -y
flatpak install flathub com.github.zocker_160.SyncThingy -y
#flatpak install flathub org.standardnotes.standardnotes -y

#flatpak install flathub io.gitlab.librewolf-community -y
flatpak install flathub org.onlyoffice.desktopeditors -y
#flatpak install flathub org.chromium.Chromium -y
flatpak update -y

# ---- Fonts ----
echo "Intalling fonts..."
sudo dnf install jetbrains-mono-fonts -y
#sudo dnf install -y google-noto-fonts-all

sudo fc-cache -f -v

# ---- Preferences ----
#echo "set zsh as defult shell..."
#sudo chsh -s "$(which zsh)" "$USER"

# ---- Cleanup ----
echo "Cleaning up..."

sudo dnf autoremove -y

echo "Setup complete!"
