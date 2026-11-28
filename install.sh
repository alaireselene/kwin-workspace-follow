#!/usr/bin/env bash
set -euo pipefail

repo=$(cd -- "$(dirname -- "$0")" && pwd)
config_dir=${XDG_CONFIG_HOME:-$HOME/.config}
backup_dir=${XDG_STATE_HOME:-$HOME/.local/state}/kwin-workspace-follow
if kpackagetool6 --type=KWin/Script --list | grep -Fxq workspace-follow; then
    kpackagetool6 --type=KWin/Script --upgrade "$repo/package"
else
    kpackagetool6 --type=KWin/Script --install "$repo/package"
fi

mkdir -p "$backup_dir"
if [[ -f "$config_dir/kglobalshortcutsrc" && ! -e "$backup_dir/kglobalshortcutsrc" ]]; then
    cp -p -- "$config_dir/kglobalshortcutsrc" "$backup_dir/kglobalshortcutsrc"
fi

/usr/bin/python3 - <<'PY'
import dbus

bus = dbus.SessionBus()
service = "org.kde.kglobalaccel"
component = dbus.Interface(bus.get_object(service, "/component/kwin"), service + ".Component")
accelerator = dbus.Interface(bus.get_object(service, "/kglobalaccel"), "org.kde.KGlobalAccel")
bindings = {
    f"Window to Desktop {number}": 0x10000000 | ord(symbol)
    for number, symbol in enumerate("!@#$%", 1)
}
for name, label, component_name, component_label, _, _, keys, _ in component.allShortcutInfos():
    if name in bindings and bindings[name] in keys:
        accelerator.setForeignShortcut(
            [component_name, name, component_label, label],
            [key for key in keys if key != bindings[name]],
        )
PY

kwriteconfig6 --file kwinrc --group Plugins --key workspace-followEnabled --type bool true
busctl --user call org.kde.KWin /KWin org.kde.KWin reconfigure
printf '%s\n' 'Workspace Follow enabled. See README.md for shortcut verification.'
