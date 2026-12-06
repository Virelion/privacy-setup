# TV-on-PC Setup Plan (Dell OptiPlex)

## Goal
Turn a Dell OptiPlex (**i5-9500T, 15 GB RAM**) into a living-room TV/computer setup that is comfortable to use from a couch with a remote keyboard (no mouse).

## Requirements to solve
1. **Native-like app support** for: Prime Video, Netflix, HBO GO (or HBO Max, depending on region), Spotify, YouTube.
2. **Remote-keyboard-only control** (no mouse required for daily use).
3. **At least Full HD (1080p)** playback.

---

## Hardware checklist
- **PC:** Dell OptiPlex, i5-9500T (6c/6t, 35W), 15 GB RAM - more than enough for 1080p streaming and light desktop use.
- **Video/audio out:** HDMI or DisplayPort to TV/monitor (DP-to-HDMI cable/adapter if needed). Confirm audio passes over HDMI.
- **Storage:** SSD strongly recommended (120 GB+). If it's on an HDD, swap to an SSD for snappy boot/app launch.
- **Network:** Wired Ethernet preferred for stable 1080p streaming; Wi-Fi works if signal is solid (>= 10 Mbps for 1080p).
- **Remote input (no mouse):**
  - Recommended: **wireless mini keyboard with integrated touchpad** (e.g. Logitech K400 Plus) - touchpad is there as a fallback but daily use should not require it.
  - Alternative: **airmouse/remote with keyboard** (e.g. WeChip G20) or a Bluetooth remote (e.g. 8BitDo) + on-screen keyboard.
  - Optional: **FLIRC USB** receiver to use any IR TV remote as keyboard keys.
- **Optional:** USB Bluetooth dongle (if not built in) for Bluetooth remotes/headphones.

## Key constraint (be honest)
"Native apps" + "Full HD" for Netflix/Prime on a PC depends heavily on **OS and DRM (Widevine)**:

| Option | Netflix/Prime/HBO apps | 1080p DRM reliability | Keyboard-only UX | Privacy |
|---|---|---|---|---|
| **Windows 10/11 + Store apps / Edge** | Best (real apps/PWAs) | **Best (PlayReady/Widevine L1 in Edge)** | Good | Weaker (telemetry) |
| **Linux + Brave/Chromium PWAs (browser kiosk)** | Web apps (app-like) | **Mixed** (Widevine L3 on Linux often caps Netflix at 720p; Prime/YouTube often 1080p) | Good with setup | Better (Brave has built-in tracking protection) |
| **Linux + Kodi + addons** | Addon-based (not official apps) | Mixed (Widevine L3 limits) | Fully remote-friendly, but UI can feel awkward/clunky | Better |
| **Android-x86 / BlissOS / Android TV x86 (on PC)** | Real Android apps | **Usually poor on generic PC** (no Widevine L1 => SD/720p, some apps refuse to run) | Touch-first; needs tweaking for keyboard/remote | Mixed |
| **Waydroid (Android apps inside Linux)** | Android apps in a window | Poor for DRM/HD; not a TV UI | Awkward for couch use | Better |

> **Note on HBO GO:** HBO GO has been discontinued/replaced by HBO Max (Max) in many regions. Confirm which service name applies in your region and substitute it in the steps below.

**Recommendation (pragmatic, updated):** Skip Kodi if its UI doesn't fit you. The best balance on this PC is **Linux (Ubuntu LTS or Linux Mint) + Brave (or Chromium) in an app/kiosk-style browser setup** (PWAs / `youtube.com/tv`), with a simple full-screen launcher. This gives familiar web-app UIs, keeps privacy decent, and is easy to control from a remote keyboard.

**About Android on this OptiPlex:** tempting for "native apps", but on generic x86 PCs it usually disappoints - missing Widevine L1 (so Netflix/Prime/Max often capped to SD/720p or broken), uneven hardware support, and a touch-oriented UI. It only makes sense if you accept those limits and want to experiment (BlissOS/PrimeOS). For guaranteed native apps + 1080p DRM, **Windows 11** is the reliable PC option; for guaranteed native Android TV apps + 1080p, a **cheap Android TV/Google TV stick** (Chromecast with Google TV, Fire TV Stick) plugged into the TV is the most reliable route (the OptiPlex can then be used as a companion PC/browser box).

Below is a concrete plan for the recommended Linux path, with a Windows fallback noted.

---

## Recommended plan: Linux + Brave browser PWA "apps" (Wayland, couch-friendly, no Kodi)

### 1. Install the OS
- Install **Ubuntu LTS** or **Linux Mint Cinnamon/Xfce** (Mint is friendly and lightweight).
- During install: enable auto-login (living-room device), enable disk encryption only if you are comfortable entering the passphrase with the remote keyboard on boot (otherwise skip for convenience).
- Update system: `sudo apt update && sudo apt upgrade -y`.
- Install GPU/mesa drivers (Intel UHD 630 on i5-9500T uses the built-in `i915` driver - works out of the box). Verify hardware acceleration:
  - `sudo apt install vainfo intel-media-va-driver`
  - `vainfo` should show H.264/HEVC/VP9 decode.

### 2. Make it behave like a TV box (boot & display)
- Set TV/monitor as the only display, resolution **1920x1080 (Full HD)**, refresh rate 60 Hz (or match TV).
- Disable screen blank/sleep during playback; set a reasonable idle suspend if desired.
- Enable audio over HDMI/DP and set as default output. Test with `speaker-test` and a YouTube video.
- Auto-start the TV Home desktop entry (see step 5) on login. Hide the mouse cursor when idle (KDE setting / `unclutter` equivalent as appropriate for the session).

### 3. Install the streaming "apps" (PWA/app style)
Use **Brave** (Chromium-based, good privacy defaults). Install each service as an app (Brave menu -> "More tools" -> "Create shortcut..." -> check "Open as window") so they get their own window and launcher icon. Enable Widevine when prompted (brave://settings/extensions -> Widevine).

| Service | How to install | Notes |
|---|---|---|
| **YouTube** | Chrome PWA from `youtube.com/tv` (TV UI, arrow-key friendly) or `youtube.com` | 1080p works fine. `youtube.com/tv` is ideal for remote control. |
| **Netflix** | Chrome PWA from `netflix.com` | Works, but on Linux often capped at **720p (Widevine L3)**. Confirm in playback stats (`Ctrl+Shift+Alt+D` on some builds) / "HD" indicator. |
| **Prime Video** | Chrome PWA from `primevideo.com` | Typically 1080p in Chrome. |
| **HBO GO / Max** | Chrome PWA from the regional site (`hbogo.*` / `max.com`) | Depends on region; verify 1080p. |
| **Spotify** | Native Linux app: `sudo snap install spotify` or official apt repo | Native, keyboard friendly. Alternative: `open.spotify.com` PWA. |

**DRM check:** In Brave open `brave://components` and ensure Widevine Content Decryption Module is up to date. If 1080p Netflix is mandatory and Linux caps it at 720p, switch this machine to the Windows track (see fallback below).

### 4. Keyboard-only / remote control (no mouse)
Goal: every daily action is possible with arrow keys, Enter, Esc, Backspace, and a few media keys. **App switching must be deterministic (one key = one app), not dependent on a flaky launcher UI.**

- **Remote keyboard:** pair the wireless keyboard/remote. Verify all keys (arrows, Enter, Esc, volume, play/pause) with `evtest`.
- **Core rule (important):** every app action is defined once as a `.desktop` entry. Keyboard shortcuts trigger the same desktop entry/command as clicking the icon. This keeps shortcut and desktop behavior identical.
- **Core shortcuts (set once, during setup):**
  - **One key per app** (recommended): assign a global shortcut to each TV `.desktop` entry (Home/YouTube/Netflix/Prime/HBO/Spotify). Avoids window cycling.
  - **Home key:** activates the Home launcher desktop entry.
  - **Close app:** `Alt+F4` (map a remote button to it if needed).
  - **Fallback switch:** `Alt+Tab` (backup only).
  - Volume up/down/mute, play/pause/next/prev media keys.
- **Browser/app navigation:**
  - `youtube.com/tv` is fully arrow-key navigable (designed for remotes) - prefer it over regular YouTube.
  - Netflix/Prime/Max web UIs are mostly arrow+Enter navigable; test each.
  - Spotify desktop supports keyboard shortcuts (Ctrl+L search, arrows, Enter, space play/pause).
- **Make it mouse-free in practice:**
  - Hide cursor after inactivity (KDE setting or `unclutter` equivalent for your session).
  - Install an on-screen keyboard (`onboard`/`maliit-keyboard`) for rare text entry; bind a hotkey to toggle it.
  - Keep text entry rare: sign in to all services during setup with a real keyboard/mouse.

### 5. Build a simple "TV home screen" (Wayland / KDE Plasma, no Plasma Bigscreen)
**Avoid Plasma Bigscreen** for this use case if app switching felt problematic. Use a plain Plasma (Wayland) desktop session with a TV-style home screen and deterministic shortcuts.

Recommended approach: **plain KDE Plasma (Wayland) + Brave PWAs in app mode + `.desktop` entries as the single source of truth**.

#### 5.1 Desktop entries (single source of truth)
Create one `.desktop` file per app (e.g. in `~/.local/share/applications/`). The `Exec=` line is the only place the launch/switch logic lives; shortcuts and menu icons both use it.

Example `~/.local/share/applications/tv-youtube.desktop`:
```ini
[Desktop Entry]
Type=Application
Name=TV YouTube
Comment=YouTube TV (Brave app mode)
Exec=/home/<user>/.local/bin/tv-open youtube.com__tv.Brave-browser brave-browser --user-data-dir=/home/<user>/.config/tv-brave --ozone-platform-hint=auto --app=https://www.youtube.com/tv
Icon=brave-browser
Terminal=false
Categories=Video;AudioVideo;
```

Create similar entries for:
- `tv-netflix.desktop` -> `--app=https://www.netflix.com/browse`
- `tv-prime.desktop` -> `--app=https://www.primevideo.com`
- `tv-hbo.desktop` -> `--app=https://play.hbogo.com/` (adjust to region/Max URL)
- `tv-spotify.desktop` -> `spotify` (native) or Brave app URL
- `tv-home.desktop` -> local home page (`--app=file:///home/<user>/tv-home/index.html`)

Use a dedicated Brave profile for streaming (`--user-data-dir=$HOME/.config/tv-brave`) so TV apps are isolated from personal browsing.

#### 5.2 `tv-open` wrapper (pause background media + focus/launch)
To fix the "app keeps playing in background when I switch away" problem, each desktop entry runs a small wrapper. The wrapper pauses media first, then focuses/launches the target.

Example `~/.local/bin/tv-open` (reference; logic lives behind desktop entries):
```bash
#!/usr/bin/env bash
set -euo pipefail
window_match="${1:?usage: tv-open <window-match> <command> [args...]}"
shift

# 1) Pause all MPRIS players (Brave/Spotify) so background playback stops.
if command -v playerctl >/dev/null 2>&1; then
  playerctl -a pause >/dev/null 2>&1 || true
fi

# 2) On KDE Wayland, try to focus an existing window (requires kdotool or a
#    KDE window-activation helper). If unavailable, fall through to launch.
if command -v kdotool >/dev/null 2>&1; then
  # kdotool is a KDE Wayland-friendly xdotool-like tool (may require its KWin script).
  if kdotool search --class "$window_match" windowactivate >/dev/null 2>&1; then
    exit 0
  fi
fi

# 3) Launch (or let Brave handle it).
exec "$@"
```

Notes:
- `playerctl` solves the background-playback problem and works on Wayland.
- Window focusing on Wayland is compositor-specific. On KDE Plasma Wayland, `kdotool` is the simplest option; if it's not installed/working, the fallback is to launch the app (and accept that focus may need one Alt+Tab) while still pausing background media.
- If Brave PWA/app-window reuse behaves well on your system, you may not need the focus step; verify during setup.
- `wmctrl`/`xdotool` are X11-only (not used in this Wayland plan).

#### 5.3 Shortcuts = same desktop entries
In KDE System Settings -> Shortcuts, assign a global shortcut to each TV application/desktop entry (e.g. F1 Home, F2 YouTube, F3 Netflix, F4 Prime, F5 HBO/Max, F6 Spotify). Because the shortcut triggers the same `.desktop` entry, it behaves exactly like launching the icon.

Also set:
- `Alt+F4` close window (default)
- media keys (volume/play/pause) as needed

#### 5.4 Optional local home screen
Create a small local `~/tv-home/index.html` with big tiles (YouTube / Netflix / Prime / HBO / Spotify). Make it keyboard-navigable (large `<a>` buttons, visible focus ring, arrow/Tab + Enter). This is just a visual menu; the real reliability comes from the per-app desktop-entry shortcuts.

#### 5.5 Autostart
- Auto-login to the plain Plasma (Wayland) desktop session (not Bigscreen mode).
- Autostart the Home desktop entry (or YouTube TV) via Plasma Autostart.
- Disable lock screen and notifications/popups during normal use.

### 6. Audio, video, and power polish
- Confirm 1080p output: KDE Display settings show `1920x1080` (or `xrandr`/`kscreen-doctor` as appropriate).
- Confirm hardware-accelerated video decode in Brave (`brave://gpu`, `brave://media-internals`) to keep CPU low.
- Set power profile to balanced; disable suspend-while-playing (KDE presentation mode / caffeine equivalent).
- Configure HDMI-CEC if your TV and hardware support it (Pulse-Eight CEC adapter) so the TV remote can send keys - optional.

### 7. Privacy hardening (fits privacy-setup)
- Use a separate user account with no personal admin data.
- Use Brave for streaming; keep a dedicated Brave profile only for TV/streaming (Widevine) separate from personal browsing. Brave's built-in shields help with tracking.
- Disable telemetry where possible, use DNS-over-HTTPS (e.g. NextDNS/Quad9), block trackers at DNS level (Pi-hole optional).
- Keep the system on auto-security-updates.

### 8. Verify against requirements
- [ ] Prime Video plays at 1080p, controllable by keyboard only.
- [ ] Netflix plays (note resolution), controllable by keyboard only.
- [ ] HBO GO/Max plays at 1080p, controllable by keyboard only.
- [ ] Spotify plays, controllable by keyboard only.
- [ ] YouTube plays at 1080p, controllable by keyboard only.
- [ ] Boot -> home screen -> app -> playback works with no mouse.
- [ ] Audio over HDMI works; volume keys work.

---

## Fallback: Windows 10/11 track (if 1080p Netflix DRM is mandatory)
Use this if Linux Widevine L3 blocks 1080p on Netflix/Prime.

1. Install **Windows 10/11** (Pro or LTSC for less bloat). Apply privacy debloat (O&O ShutUp10++, disable telemetry) - keep it consistent with the privacy-setup goal.
2. Install apps: **Netflix, Prime Video, Spotify** from Microsoft Store; **Max/HBO** from Store or web; **YouTube** as Edge/Chrome PWA (`youtube.com/tv`).
3. Use **Microsoft Edge** for web playback (best PlayReady DRM = reliable 1080p/4K).
4. Auto-login + boot into a kiosk/launcher (Shell Launcher, or auto-start Kodi/Steam Big Picture style menu).
5. Same keyboard-only setup: remote keyboard, mapped media keys, on-screen keyboard for rare input.

This guarantees Full HD DRM but trades some privacy (mitigate with hardening).

---

## Suggested shopping / prep list
- [ ] SSD (if not present)
- [ ] HDMI cable (or DP-to-HDMI)
- [ ] Wireless remote keyboard (e.g. Logitech K400 Plus)
- [ ] (Optional) FLIRC USB + existing TV remote
- [ ] USB installer (8 GB+) for chosen OS

## Next steps
1. Confirm which OS track to use (Linux privacy-first vs Windows DRM-guaranteed).
2. Confirm the exact HBO service/region (HBO GO vs Max).
3. Confirm whether "1080p Netflix specifically" is a hard must (drives OS choice).
4. Install OS and follow the checklist above, ticking off verification items.
