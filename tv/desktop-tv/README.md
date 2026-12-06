# TV desktop entries

Desktop entry templates for the TV setup (Wayland/KDE Plasma). Symlink these into `~/.local/share/applications/` after adjusting paths.

## Files
- `tv-*.desktop` - one entry per app (Home, YouTube, Netflix, Prime Video, HBO, Spotify)
- `icons/` - icon placeholders (add your own icons; see `icons/README.md`)

## Before using
1. Ensure `playerctl` is installed (pause-on-switch): `sudo apt install playerctl`
2. (Optional, KDE Wayland window focus) install `kdotool` if you want focus-existing-window behavior.
3. Adjust `Exec=` URLs/paths if needed:
   - HBO entry uses `https://play.hbogo.com/` as a placeholder - change to your regional HBO/Max URL.
   - TV Home entry points to `file:///home/mziemba/tv-home/index.html` - create that file or change the path.
   - The wrapper is referenced as `/home/mziemba/git/privacy-setup/tv/bin/tv-open` (repo path). Change if you move the repo.
4. Add your icons into `icons/` (filenames referenced by the `.desktop` files): see `icons/README.md`.
5. Symlink entries:
   - `ln -s /home/mziemba/git/privacy-setup/tv/desktop-tv/tv-*.desktop ~/.local/share/applications/`
6. In KDE System Settings -> Shortcuts, assign global shortcuts to these same desktop entries (so shortcuts and icons behave identically).

## Notes
- `Exec=` uses `tv-open` so background media is paused before switching (fixes Brave `--app` background playback).
- Global shortcuts should be assigned to these same desktop entries in KDE System Settings, so shortcuts and icons behave identically.
- Confirm window match classes with your window tool after first launch and adjust the first argument to `tv-open` if needed.
