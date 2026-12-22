# MangoPeel — Void Linux + MangoWM (Moss Dark)

Minimalist Void Linux setup with MangoWM, a 100% square aesthetic (no rounded borders or gaps), and the **Moss Dark** color palette.

## 1. Enable Repositories & Install Packages (`xbps`)

First, update the system and enable the `nonfree` and `multilib` repositories so packages like `nvidia`, `nvidia-libs`, `steam`, or `vesktop` are available:

```
sudo xbps-install -Su
sudo xbps-install -S void-repo-nonfree void-repo-multilib void-repo-multilib-nonfree
sudo xbps-install -S

```

Then install all packages from `packages.txt`:

```
sudo xbps-install -S $(cat packages.txt)

```

## 2. Compile `wayfreeze` (Frozen-Screen Screenshots)

`wayfreeze` is not in the official Void Linux repositories, so it needs to be compiled with Cargo (requires `rust`, `cargo`, `pkg-config`, `wayland-devel`, and `libxkbcommon-devel`, already included in `packages.txt`):

```
git clone https://github.com/Jappie3/wayfreeze.git /tmp/wayfreeze
cd /tmp/wayfreeze
cargo build --release
sudo install -Dm755 target/release/wayfreeze /usr/local/bin/wayfreeze
cd ~ && rm -rf /tmp/wayfreeze

```

## 3. Clone & Copy Dotfiles (`cp`)

Clone the repository and copy the configuration files to `~/.config/`:

```
git clone https://github.com/biribix/MangoPeel.git ~/MangoPeel
mkdir -p ~/.config
cp -r ~/MangoPeel/.config/* ~/.config/

```

Make the scripts executable and create the screenshots folder:

```
chmod +x ~/.config/mango/screenshot.sh ~/.config/mango/wallpaper.sh ~/.config/waybar/powermenu.sh
mkdir -p ~/Pictures/Screenshots

```

## 4. Icons (`MacTahoe` & `MacTahoe-dark`) & GTK Dark Mode

1. Copy the `MacTahoe` and `MacTahoe-dark` folders into `~/.local/share/icons/`.

2. Ensure `MacTahoe-dark` inherits `MacTahoe` and `Adwaita`:

   ```
   sed -i 's/^Inherits=.*/Inherits=MacTahoe,Adwaita,hicolor/' ~/.local/share/icons/MacTahoe-dark/index.theme
   
   ```

3. Regenerate the icon cache for both themes (prevents broken icons in Nautilus and Rofi):

   ```
   gtk-update-icon-cache -f -t ~/.local/share/icons/MacTahoe
   gtk-update-icon-cache -f -t ~/.local/share/icons/MacTahoe-dark
   
   ```

4. Force dark mode in GTK/libadwaita apps:

   ```
   gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
   
   ```

   *(You can also verify or apply the icon theme using `nwg-look`).*

## 5. Session with Greetd / `tuigreet`

In `/etc/greetd/config.toml`, make sure to launch MangoWM with `dbus-run-session` so Nautilus, the clipboard, and notifications (`mako`) work properly:

```
command = "tuigreet --time --remember --power-shutdown 'loginctl poweroff' --power-reboot 'loginctl reboot' --cmd 'dbus-run-session mango'"

```

## Configuration & Keybinding Summary

* **Screenshots:**

  * `Print`: runs `~/.config/mango/screenshot.sh` (freezes screen with `wayfreeze`, selects area with `slurp`, saves to `~/Pictures/Screenshots/`, copies with `wl-copy`, and notifies via `mako`).

  * `Shift + Print`: direct full-screen capture.

* **Alacritty:** active transparency and `colors.selection` set to `#52796f` to avoid opaque gray blocks.

* **Neovim (LazyVim):**

  * Absolute line numbers (`relativenumber = false`).

  * Transparent `CursorLine` and `Visual` highlight set to `#52796f`.

  * Smooth scroll animation disabled (`snacks.nvim`).

  * LSP progress messages (`lua_ls`) hidden (`noice.nvim`).

* **Mako:** square notifications with `#52796f` border and `default-timeout=5000` (5 seconds).

* **Rofi:** fullscreen horizontal grid (`moss-dark.rasi`) + isolated compact power menu (`~/.config/waybar/powermenu.sh`).

## How to Update the Repo in the Future

```
mkdir -p ~/Templates/MangoPeel/.config
cp -r ~/.config/{alacritty,mako,mango,nvim,rofi,waybar} ~/Templates/MangoPeel/.config/
cd ~/Templates/MangoPeel
git add .
git commit -m "Update dotfiles"
git push

```
