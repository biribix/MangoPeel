#!/usr/bin/env bash

# Opciones del menú
shutdown="Shutdown"
reboot="Reboot"
logout="Log out"
firmware="Reboot into firmware"

# Tema aislado y compacto (sin espacio para iconos)
rofi_theme='
* {
    font:             "monospace bold 14";
    background-color: transparent;
    text-color:       #e6e6e6;
    border-radius:    0px;
    margin:           0px;
    padding:          0px;
    spacing:          0px;
}
window {
    fullscreen:       false;
    width:            340px;
    location:         center;
    anchor:           center;
    background-color: #141414;
    border:           2px;
    border-color:     #52796f;
    padding:          10px;
}
mainbox {
    spacing:  0px;
    children: [ listview ];
}
listview {
    columns:       1;
    lines:         4;
    flow:          vertical;
    fixed-columns: true;
    fixed-height:  true;
    spacing:       4px;
    scrollbar:     false;
    border:        0px;
}
element {
    orientation:      horizontal;
    children:         [ element-text ];
    padding:          10px 14px;
    background-color: #141414;
    text-color:       #d4d4d4;
}
element normal.normal,
element alternate.normal {
    background-color: #141414;
    text-color:       #d4d4d4;
}
element-icon {
    enabled: false;
    size:    0px;
}
element selected.normal {
    background-color: #52796f;
    text-color:       #e6e6e6;
}
element-text {
    horizontal-align: 0.5;
    vertical-align:   0.5;
    text-color:       inherit;
}
'

chosen="$(printf "%s\n%s\n%s\n%s" "$shutdown" "$reboot" "$logout" "$firmware" | rofi -no-config -dmenu -i -no-show-icons -no-fixed-num-lines -hover-select -me-select-entry "" -me-accept-entry "MousePrimary" -theme-str "$rofi_theme")"

case "$chosen" in
"$shutdown")
  loginctl poweroff 2>/dev/null || sudo poweroff
  ;;
"$reboot")
  loginctl reboot 2>/dev/null || sudo reboot
  ;;
"$logout")
  pkill -TERM -u "$USER" mango || loginctl terminate-session "$XDG_SESSION_ID"
  ;;
"$firmware")
  loginctl reboot --firmware-setup 2>/dev/null || sudo efibootmgr --bootnext $(efibootmgr | awk '/BootCurrent/ {print $2}') 2>/dev/null
  ;;
esac
