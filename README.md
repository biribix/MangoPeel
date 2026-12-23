# MangoPeel — Void Linux + MangoWM (Moss Dark)

Minimalist Void Linux setup with MangoWM, a 100% square aesthetic (no rounded corners or gaps), and the **Moss Dark** color palette.

## 1. Enable Repositories & Install Packages (`xbps`)

First, update the system and enable the `nonfree` and `multilib` repositories so packages like `nvidia`, `nvidia-libs`, `steam`, and `vesktop` are available:

```bash
sudo xbps-install -Su
sudo xbps-install -S void-repo-nonfree void-repo-multilib void-repo-multilib-nonfree
sudo xbps-install -S
```

Then install all packages listed in `packages.txt`:

```bash
sudo xbps-install -S $(cat packages.txt)
```

---

## 2. Enable Services (`runit`)

Enable the required system services by linking them into `/var/service/`:

```bash
sudo ln -s /etc/sv/dbus /var/service/
sudo ln -s /etc/sv/greetd /var/service/
sudo ln -s /etc/sv/zramen /var/service/
```

*(Base services like `acpid`, `agetty-tty1`–`6`, `dhcpcd`, and `udevd` are already enabled by default on a fresh Void Linux install.)*

> **Note on `elogind`:** Do **not** enable `/etc/sv/elogind` if `dbus` is already active and launching it automatically—otherwise `elogind` may loop and print `elogind is already running` over `tuigreet`. If it is currently enabled, remove the symlink with:
> ```bash
> sudo rm /var/service/elogind
> ```

---

## 3. Compile `wayfreeze` (Frozen-Screen Screenshots)

`wayfreeze` is not in the official Void Linux repositories, so it needs to be compiled with Cargo (requires `rust`, `cargo`, `pkg-config`, `wayland-devel`, and `libxkbcommon-devel`, already included in `packages.txt`):

```bash
git clone [https://github.com/Jappie3/wayfreeze.git](https://github.com/Jappie3/wayfreeze.git) /tmp/wayfreeze
cd /tmp/wayfreeze
cargo build --release
sudo install -Dm755 target/release/wayfreeze /usr/local/bin/wayfreeze
cd ~ && rm -rf /tmp/wayfreeze
```

---

## 4. Clone & Copy Dotfiles (`cp`)

Clone the repository and copy the configuration files to `~/.config/`:

```bash
git clone [https://github.com/biribix/MangoPeel.git](https://github.com/biribix/MangoPeel.git) ~/MangoPeel
mkdir -p ~/.config
cp -r ~/MangoPeel/.config/* ~/.config/
```

Make the scripts executable and create the screenshots folder:

```bash
chmod +x ~/.config/mango/screenshot.sh ~/.config/mango/wallpaper.sh ~/.config/waybar/powermenu.sh ~/.config/mango/cliphist-rofi.sh
mkdir -p ~/Pictures/Screenshots
```

---

## 5. Icons (`MacTahoe` & `MacTahoe-dark`) & GTK Dark Mode

1. Copy the `MacTahoe` and `MacTahoe-dark` folders into `~/.local/share/icons/`.
2. Ensure `MacTahoe-dark` inherits `MacTahoe` and `Adwaita`:
   ```bash
   sed -i 's/^Inherits=.*/Inherits=MacTahoe,Adwaita,hicolor/' ~/.local/share/icons/MacTahoe-dark/index.theme
   ```
3. Regenerate the icon cache for both themes (prevents broken icons in Nautilus and Rofi):
   ```bash
   gtk-update-icon-cache -f -t ~/.local/share/icons/MacTahoe
   gtk-update-icon-cache -f -t ~/.local/share/icons/MacTahoe-dark
   ```
4. Force dark mode in GTK/libadwaita apps:
   ```bash
   gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
   ```
   *(You can also verify or apply the icon theme using `nwg-look`.)*

---

## 6. Session with Greetd / `tuigreet`

In `/etc/greetd/config.toml`, launch MangoWM with `dbus-run-session` so Nautilus, the clipboard, and notifications (`mako`) work properly. Use `loginctl` for shutdown and reboot actions since `elogind` is installed (this avoids needing `sudo` permissions for the `_greetd` user):

```toml
command = "tuigreet --time --remember --power-shutdown 'loginctl poweroff' --power-reboot 'loginctl reboot' --cmd 'dbus-run-session mango'"
```

*(Alternative: if you prefer using `'sudo poweroff'` and `'sudo reboot'`, run `sudo visudo` and grant passwordless permission to `_greetd`:)*

```text
_greetd ALL=(ALL) NOPASSWD: /usr/bin/poweroff, /usr/bin/reboot
```

---

## Audio (PipeWire + WirePlumber)

For audio to work properly on Void Linux (with support for PulseAudio and ALSA applications) and for the `VOL` module to appear in Waybar, perform the following configuration once:

### 1. PipeWire and WirePlumber Symlinks
Make sure PipeWire automatically starts `wireplumber` and `pipewire-pulse`:

```bash
sudo mkdir -p /etc/pipewire/pipewire.conf.d
sudo ln -sf /usr/share/examples/wireplumber/10-wireplumber.conf /etc/pipewire/pipewire.conf.d/
sudo ln -sf /usr/share/examples/wireplumber/20-pipewire-pulse.conf /etc/pipewire/pipewire.conf.d/
```

### 2. ALSA Integration
Enable ALSA output through PipeWire:

```bash
sudo mkdir -p /etc/alsa/conf.d
sudo ln -sf /usr/share/alsa/alsa.conf.d/50-pipewire.conf /etc/alsa/conf.d/
sudo ln -sf /usr/share/alsa/alsa.conf.d/99-pipewire-default.conf /etc/alsa/conf.d/
```

### 3. Permissions and D-Bus Session
If you are not using `elogind`, add your user to the `audio` and `video` groups:

```bash
sudo usermod -aG audio,video "$USER"
```

In addition, the `dbus` service must be enabled (`/var/service/dbus`) and MangoWM must be launched with `dbus-run-session mango`.

### 4. Volume Control
In Waybar, the `VOL` module is configured with `wireplumber`:
- **Left click:** mute / unmute sound.
- **Right click:** open `pwvucontrol`.
- **Mouse wheel:** raise / lower volume.

*(After adding the groups, log out or reboot for the changes to take effect).*

## Configuration & Keybinding Summary

- **Screenshots:**
  - `Print`: runs `~/.config/mango/screenshot.sh` (freezes screen with `wayfreeze`, selects area with `slurp`, saves to `~/Pictures/Screenshots/`, copies with `wl-copy`, and notifies via `mako`).
  - `Shift + Print`: direct full-screen capture.
- **Alacritty:** active transparency and `colors.selection` set to `#52796f` to avoid opaque gray blocks.
- **Neovim (LazyVim):**
  - Absolute line numbers (`relativenumber = false`).
  - Transparent `CursorLine` and `Visual` highlight set to `#52796f`.
  - Smooth scroll animation disabled (`snacks.nvim`).
  - LSP progress messages (`lua_ls`) hidden (`noice.nvim`).
- **Mako:** square notifications with `#52796f` border and `default-timeout=5000` (5 seconds).
- **Rofi:** fullscreen horizontal grid (`moss-dark.rasi`) + isolated compact power menu (`~/.config/waybar/powermenu.sh`).

---

## How to Update the Repo in the Future

```bash
mkdir -p ~/Templates/MangoPeel/.config
xbps-query -m | xargs -n1 xbps-uhelper getpkgname > packages.txt

cp -r ~/.config/{alacritty,mako,mango,nvim,rofi,waybar,yazi,swaylock} ~/Templates/MangoPeel/.config/
cd ~/Templates/MangoPeel
git add .
git commit -m "Update dotfiles"
git push
```
