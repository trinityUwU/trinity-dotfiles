# trinity-dotfiles

Arch Linux dotfiles. Hyprland + Waybar + Hyde avec Illogical Impulse packages.

## Structure

```
.config/
  ├── hypr/          # Hyprland config (keybinds, general, monitors, rules)
  ├── waybar/        # Waybar status bar (modules, includes, styling)
  └── hyde/          # Hyde theme/profile manager
.local/share/fonts/  # Custom fonts (Illogical Impulse variants)
packages.txt         # Illogical Impulse package list
install.sh           # Restoration script
```

## Restore sur nouvelle machine

```bash
git clone https://github.com/trinityUwU/trinity-dotfiles.git ~/trinity-dotfiles
cd ~/trinity-dotfiles
chmod +x install.sh
./install.sh
```

### Étapes manuelles après install.sh

1. **Illogical Impulse packages** :
   ```bash
   pacman -S $(cat packages.txt | tr '\n' ' ')
   ```

2. **Polices** (si pas déjà installées via package meta) :
   ```bash
   fc-cache -fv ~/.local/share/fonts
   ```

3. **Redémarrer Hyprland** ou rebooter.

## Customisation

- Configs perso : ajoute des fichiers dans `~/.config/hypr/custom/`
- Waybar : modules dans `~/.config/waybar/modules/`
- Thème : edite `~/.config/hyde/config.toml`

## Notes

- **env vars** : sourced via `hyprland/env.conf` et `custom/env.conf`
- **Keybinds** : définis dans `hyprland/keybinds.conf` + `custom/keybinds.conf`
- **Monitors** : config via `monitors.conf` (nwg-displays compatible)
- **Waybar modules** : includes dynamiques via `$XDG_CONFIG_HOME/waybar/modules/*json*`

---

Généré automatiquement. Dernière sync : 2026-05-02
