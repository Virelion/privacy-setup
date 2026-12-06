# TV desktop entries

Desktop entry templates for the TV setup (Wayland/KDE Plasma).

## Files
- `tv-*.desktop` - one entry per app (Home, YouTube, Netflix, Prime Video, HBO, Spotify)
- `icons/` - icon placeholders (add your own icons; see `icons/README.md`)

## Design
- Each `.desktop` entry has a simple `Exec=tv-open <app>` (no hardcoded repo paths).
- `tv-open` (from this repo: `tv/bin/tv-open`) contains the launch/focus/pause logic and uses `$HOME` internally.
- Setup symlinks `tv-open` into `~/.local/bin/` and desktop entries/icons into the standard user locations.
- Repo contract: this repo lives at `~/git/privacy-setup`.

## Before using
1. Ensure `playerctl` is installed (pause-on-switch): `sudo apt install playerctl`
2. (Optional, KDE Wayland window focus) install `kdotool` if you want focus-existing-window behavior.
3. Adjust app URLs/names if needed in `~/git/privacy-setup/tv/bin/tv-open`:
   - `hbo` uses `TV_HBO_URL` (default: `https://play.hbogo.com/`) - set env or edit the script for your region/service.
   - `home` opens `file://$HOME/tv-home/index.html` - create that file or change the path.
4. Add your icons into `icons/` (see `icons/README.md`).
5. Run setup script (links `tv-open`, desktop entries, icons):
   - `bash ~/git/privacy-setup/tv/setup.sh`
6. In KDE System Settings -> Shortcuts, assign global shortcuts to these same desktop entries (so shortcuts and icons behave identically).

## Notes
- `tv-open` pauses MPRIS media before switching (fixes Brave `--app` background playback).
- Confirm window match classes with your window tool after first launch and adjust matches in `tv/bin/tv-open` if needed.
