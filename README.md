<div align="center">

> [!WARNING]
> **This is an experimental fork** ([upstream: zacharytgray/HyprMac](https://github.com/zacharytgray/HyprMac)) used to try out some opinionated ideas — starting with Hyprland-style per-app rules. It builds as **HyprMacExperiments** with its own bundle ID, its own config directory (`~/Library/Application Support/HyprMacExperiments/`, iCloud folder and status bar state file included, plus its own `hyprmac-experiments://` link scheme) so it can be installed and switched with a regular HyprMac install without the two ever sharing state — the first launch copies an existing HyprMac config over once. Auto-updates are disabled, and there is no stability promise: features may change or disappear without notice.


<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/readme/logo-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/readme/logo-light.png">
  <img src="docs/readme/logo-light.png" width="340" alt="HyprMac">
</picture>

### Tile your Mac from the keyboard.

A keyboard-driven tiling window manager for macOS, inspired by [Hyprland](https://hyprland.org).<br>
Windows tile themselves in a dwindle (BSP) layout. macOS 13+, Apple silicon and Intel, SIP stays on.<br>
Free, open source, and the first real job your Caps Lock key has ever had.

[![Latest release][badge-release]][releases]
[![Downloads][badge-downloads]][releases]
[![Stars][badge-stars]][stargazers]
[![macOS 13 or later][badge-macos]](#install)
[![MIT license][badge-license]](LICENSE)

**[<kbd> <br> Install <br> </kbd>](#install)**&nbsp;
**[<kbd> <br> Features <br> </kbd>](#what-it-does)**&nbsp;
**[<kbd> <br> Keys <br> </kbd>](#the-five-keys-to-know)**&nbsp;
**[<kbd> <br> Docs <br> </kbd>](#docs)**&nbsp;
**[<kbd> <br> hyprmac.app <br> </kbd>][site]**

<a href="https://hyprmac.app/hyprmac-showreel.mp4">
  <img src="docs/readme/hero.webp" width="100%" alt="A messy desktop tiled with Hypr + P, then focus moving between windows, a switch to workspace 2 and back, and windows swapping">
</a>

**[▶ Watch the one-minute demo][demo]** &nbsp;·&nbsp; **[Try it in your browser][try]** &nbsp;·&nbsp; **[Download for macOS][dmg]**

</div>

## What it does

If your Mac usually looks like a pile of windows stacked on top of each other, and the one you
want is always at the bottom, HyprMac is for you. Hold one key, tap another, and the desktop
does what you asked.

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="docs/readme/tiling.webp" alt="Safari and Terminal open and slot into a tiled layout">
      <h3>Windows arrange themselves</h3>
      <p>Open an app and it slots into a tidy tiled layout. No dragging, no resizing, no digging.</p>
    </td>
    <td width="50%" valign="top">
      <img src="docs/readme/keys.webp" alt="Focus moves between windows, then windows swap places">
      <h3>Your keyboard drives</h3>
      <p><kbd>Hypr</kbd> + an arrow moves between windows. Add <kbd>Shift</kbd> to swap them.
      <kbd>Hypr</kbd> + <kbd>J</kbd> flips a split.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="docs/readme/workspaces.webp" alt="Switching between workspaces 1, 2, 3 and 10">
      <h3>Ten workspaces</h3>
      <p><kbd>Hypr</kbd> + a number jumps to a workspace. Add <kbd>Shift</kbd> to send the
      focused window there.</p>
    </td>
    <td width="50%" valign="top">
      <img src="docs/readme/scratchpad.webp" alt="Spotify drops in from the scratchpad and hides again">
      <h3>A scratchpad one key away</h3>
      <p>Keep music or notes on a floating layer. <kbd>Hypr</kbd> + <kbd>S</kbd> brings it up
      and puts it away. Give an app its own scratchpad and its own key, too.</p>
    </td>
  </tr>
</table>

<div align="center">
<table>
  <tr>
    <td align="center" valign="top"><h3>10</h3>workspaces</td>
    <td align="center" valign="top"><h3>60+</h3>default shortcuts,<br>all remappable</td>
    <td align="center" valign="top"><h3>14</h3>choices for<br>the Hypr key</td>
    <td align="center" valign="top"><h3>1,900+</h3>unit tests</td>
    <td align="center" valign="top"><h3>60+</h3>releases since<br>April 2026</td>
  </tr>
</table>
</div>

## The five keys to know

The Hypr key is Caps Lock out of the box. Hold it like a modifier.

| Keys | What happens |
|------|--------------|
| <kbd>Hypr</kbd> + <kbd>←</kbd> <kbd>→</kbd> <kbd>↑</kbd> <kbd>↓</kbd> | Move between windows |
| <kbd>Hypr</kbd> + <kbd>Shift</kbd> + <kbd>←</kbd> <kbd>→</kbd> <kbd>↑</kbd> <kbd>↓</kbd> | Swap windows around |
| <kbd>Hypr</kbd> + <kbd>1</kbd>–<kbd>9</kbd>, <kbd>0</kbd> | Jump to workspace 1–9, or 10 |
| <kbd>Hypr</kbd> + <kbd>Return</kbd> | Open Terminal |
| <kbd>Hypr</kbd> + <kbd>K</kbd> | Show every keybind |

Most people have these down in a few minutes. Forgot one? <kbd>Hypr</kbd> + <kbd>K</kbd> lists
every shortcut, and you can type to filter it. When you want more, every keybind is remappable
and you can point keys at your own scripts.

## Install

```sh
brew install --cask hyprmac
```

No Homebrew? Download **[HyprMac.dmg][dmg]**, open it, and drag HyprMac to Applications. Older
versions are on the [releases page][releases]. Using Nix or Home Manager on macOS? See
[Nix and Home Manager](docs/nix.md).

Then follow the [install guide](https://hyprmac.app/guides/install/) for first-run setup,
permissions, and the recommended macOS settings. On first launch, a short setup grants access,
picks your Hypr key and sets a few choices. An optional tutorial, about 5 minutes, then teaches the
keys on practice windows, so your own windows aren't touched.

### Beta

New features go to a beta first. Stable gets them once they've settled, and moves more slowly. To
try them early, turn on **Get beta updates** in Settings → General → Updates. Turn it off again
and you keep the beta you have until the next stable release updates you. **Download Stable**,
shown there while you run a beta, goes back right away.

Changes to how HyprMac already behaves get a switch in Settings → Advanced → Experimental. They're
on in betas and off in the first stable release that has them. In 0.30.0 they are "Return to the
window you left" and "Swap across monitors".

From the first beta on, Homebrew has `brew install --cask zacharytgray/hyprmac/hyprmac@beta`
(uninstall `hyprmac` first), and Nix has `packages.<system>.hyprmac-beta`.

**Requirements**

- macOS 13 (Ventura) or later, on Apple silicon or Intel.
- Accessibility permission, in System Settings → Privacy & Security → Accessibility.
- Nothing else. System Integrity Protection stays on.

> [!IMPORTANT]
> With Caps Lock as your Hypr key, leave Caps Lock set to **"⇪ Caps Lock"** in System Settings →
> Keyboard → Keyboard Shortcuts → Modifier Keys. Do not set it to "No Action". The pane is per
> keyboard, so check each one you use. HyprMac remaps Caps Lock to F18 itself.

<details>
<summary><b>Choosing a different Hypr key</b></summary>
<br>

Settings → Keys offers 14 choices: Caps Lock, backslash, F13–F20, and Option or Command on
either side.

- Still want Caps Lock now and then? Tap the Hypr key twice quickly. New installs have
  **Double-tap Hypr to toggle Caps Lock** on; older setups turn it on in Settings → Keys. It does not work in password fields,
  where macOS hides keys from HyprMac. Pausing tiling also gives Caps Lock back.
- While an app holds secure input (a password field, or an app that leaves it on), macOS hides every key from
  HyprMac, so Hypr shortcuts pause. Press Hypr then and HyprMac shows a notice that names the app.
- If Option or Command is your Hypr key, leave it on its default in the Modifier Keys pane too.
  Backslash and F13–F20 are not in that pane and need nothing.
- If you pick the left Option or Command key, that key plus a key HyprMac uses goes to HyprMac.
  Type shortcuts like ⌘S or ⌘T with the right-hand key.
- Shift and Control are not offered because many default shortcuts add them to Hypr. Tab and
  backtick are not offered because Hypr+Tab, Hypr+Shift+Tab, and Hypr+` are default shortcuts.
  A config that already uses one of these keys keeps working, and Settings → Keys says why it is
  no longer recommended.
- macOS gives apps no way to read the Modifier Keys setting, so HyprMac shows a reminder in
  onboarding and in Settings → Keys, with an Open Keyboard Settings button.

</details>

## More than tiling

<table>
  <tr>
    <td width="33%" valign="top">
      <b>Focus you can see</b><br>
      Inactive windows dim. Corner brackets mark the focused window while you hold Hypr, and
      they glide to the next one when focus moves.
    </td>
    <td width="33%" valign="top">
      <b>Drag with a preview</b><br>
      Drag a window onto a tile's edge to insert it there. Hold Hypr while dragging to swap.
      A highlight shows where it will land.
    </td>
    <td width="33%" valign="top">
      <b>Every monitor</b><br>
      Each workspace has a home monitor. <kbd>Hypr</kbd> + <kbd>Ctrl</kbd> + an arrow sends
      a window to the next display.
    </td>
  </tr>
  <tr>
    <td valign="top">
      <b>Overview</b><br>
      <kbd>Hypr</kbd> + <kbd>O</kbd> shows every workspace and what is on it. Name your
      workspaces and the names show up there.
    </td>
    <td valign="top">
      <b>Maximize and float</b><br>
      <kbd>Hypr</kbd> + <kbd>F</kbd> fills the display and puts the window back.
      <kbd>Hypr</kbd> + <kbd>T</kbd> floats a window above the tiles.
    </td>
    <td valign="top">
      <b>Pin apps</b><br>
      Send an app to the same workspace every time it opens, or to a scratchpad. Keep
      other apps out of tiling entirely.
    </td>
  </tr>
  <tr>
    <td valign="top">
      <b>Saved layouts</b><br>
      Save a layout for the displays you have connected. HyprMac restores it when you
      plug the same displays back in.
    </td>
    <td valign="top">
      <b>Settings, not dotfiles</b><br>
      Gaps, focus look, keybinds and the Hypr key all live in a Settings window. The same
      settings are plain JSON on disk if you want them.
    </td>
    <td valign="top">
      <b>Your own tools</b><br>
      Bind a key to any script. Drive HyprMac from Raycast or BetterTouchTool with
      <code>hyprmac://</code> links. Feed sketchybar from <code>state.json</code>.
    </td>
  </tr>
</table>

HyprMac is a signed and notarized universal app. It updates itself through Sparkle.

## For Hyprland folks

You'll feel at home. The differences are mostly macOS being macOS.

| In Hyprland | In HyprMac |
|-------------|------------|
| Dwindle&nbsp;layout | BSP dwindle. New windows split the focused one, and <kbd>Hypr</kbd> + <kbd>J</kbd> flips the split direction. |
| Workspaces | Ten virtual workspaces on keys 1–9 and 0. macOS has no public API for this, so HyprMac keeps its own and hides the other workspaces' windows when you switch. |
| Special&nbsp;workspace | The scratchpad, on <kbd>Hypr</kbd> + <kbd>S</kbd>. Named special workspaces are custom scratchpads: each holds its apps and has its own key. |
| Fullscreen | <kbd>Hypr</kbd> + <kbd>F</kbd> fills the display over the workspace. Native macOS fullscreen spawns its own Space and wrecks the layout, so HyprMac does not use it. |
| `follow_mouse` | Focus follows mouse, on by default, with an adjustable hover rate. |
| `SUPER` | The Hypr key. Caps Lock by default. |
| `hyprland.conf` | Settings, saved as JSON at `~/Library/Application Support/HyprMac/config.json`. The schema is in [Keybinds and actions](docs/keybinds-and-actions.md). |
| `exec`&nbsp;binds | Settings → Keys → Add → Command… binds a chord to any program or script. It runs directly, not through a shell, so keep pipes and redirects inside a script. |
| `hyprctl`&nbsp;`dispatch` | [`hyprmac://action/…` links](docs/external-control.md), once you turn on "Allow other apps to control HyprMac". |

Dragging works too. Drag a tiled window by its title bar onto another tile's edge to insert it
there, or hold Hypr while dragging to swap the two. The tile can be on another monitor, and an
empty workspace there takes the window whole.

## Choosing a Mac tiler

HyprMac is for you if you want Hyprland's dwindle layout, a Settings window instead of dotfiles,
and SIP left on, on macOS 13 or later on either chip. Other good tools fit other people:

- [AeroSpace](https://github.com/nikitabobko/AeroSpace) for i3-style trees, a TOML config and a CLI.
- [yabai](https://github.com/asmvik/yabai) for BSP on native Spaces and deep shell scripting. Some
  features need SIP partly disabled.
- [OmniWM](https://github.com/OmniNull/OmniWM) for dwindle plus Niri-style scrolling, on Apple
  silicon with macOS 26 or later.
- [Amethyst](https://github.com/ianyh/Amethyst) for xmonad-style layouts.

The [full comparison](https://hyprmac.app/guides/macos-tiling-window-managers/) has a side-by-side
table with a source for every claim.

## Reference

<details>
<summary><b>All default keybinds</b></summary>
<br>

Everything below is configurable in Settings → Keys. A default you delete stays
deleted; Restore Default Keys in Settings → Keys brings missing ones back. The
full reference lives at [hyprmac.app/guides/keybinds](https://hyprmac.app/guides/keybinds/).

| Shortcut | Action |
|----------|--------|
| `Hypr + ←/→/↑/↓` | Focus window in direction |
| `Hypr + ]` / `Hypr + [` | Focus the next or previous tile, clockwise from the top left, wrapping around. Floating windows are skipped |
| `Hypr + Shift + ←/→/↑/↓` | Swap window in direction; at a monitor edge, swap with the nearest tile on the adjacent monitor (Experimental switch) |
| `Hypr + Ctrl + ←/→/↑/↓` | Move window to the adjacent monitor in that direction |
| `Hypr + Ctrl + Shift + ←/→/↑/↓` | Resize focused window in direction |
| `Hypr + 1–9` / `Hypr + 0` | Switch to workspace 1–9 / workspace 10 |
| `Hypr + Shift + 1–9` / `Hypr + Shift + 0` | Move window to workspace 1–9 / workspace 10 |
| `Hypr + Ctrl + Shift + 1–9` / `Hypr + Ctrl + Shift + 0` | Move window to workspace 1–9 / 10 and switch there with it |
| `Hypr + Tab` / `Hypr + Shift + Tab` | Cycle occupied workspaces on this monitor |
| `Hypr + F` | Maximize the window, or put it back |
| `Hypr + T` | Toggle floating and tiled |
| `Hypr + Shift + T` | Cycle focus through floating windows |
| `Hypr + J` | Toggle split direction |
| `Hypr + S` / `Hypr + Shift + S` | Toggle scratchpad / send window to scratchpad, or back to its app's custom scratchpad |
| `Hypr + W` | Close window |
| `Hypr + P` | Pause tiling. While paused, Caps Lock is a normal Caps Lock again, so resume from the menu bar. With F13 to F20 or a modifier as the Hypr key, `Hypr + P` also resumes |
| `Hypr + K` | Show the keybind overlay |
| `Hypr + I` | Window rules for the focused window |
| `Hypr + O` | Show workspace overview |
| `Hypr + Ctrl + S` / `Hypr + Ctrl + R` | Save / restore the layout for this display setup |
| `Hypr + R` | Retile all spaces (also applies workspace pins) |
| `Hypr + M` | Collapse onto a single screen for screen sharing, and back *(fork)* |
| `Hypr + A` | Toggle accordion mode *(fork)* |
| `Hypr + Return` | Launch or focus Terminal |
| ``Hypr + ` `` | Warp the cursor to the menu bar |

</details>

<details>
<summary><b>Pinning apps to workspaces</b></summary>
<br>

Settings → Workspaces → "Pin apps" sends an app to a workspace of your choice, or to a scratchpad.
Every new window of a pinned app opens there, and HyprMac shows it. An app pinned to a scratchpad
also goes back there at launch and on **Hypr + R**, with the scratchpad left closed. If a pinned
workspace is full, the window goes to the next one with room. **Hypr + R** (Retile all
spaces) also moves a pinned app's open windows back to its workspace. An app that always floats
can be pinned too: it goes to its workspace and stays floating.

</details>

<details>
<summary><b>Custom scratchpads</b></summary>
<br>

Settings → Workspaces → Scratchpads → "New scratchpad" → Create makes a scratchpad for one or more apps.
Give it a name, a key and its apps. Every window of those apps lives there.

- The key opens the apps if they aren't running, and brings the scratchpad up. Press it again
  to put it away.
- One scratchpad is up at a time. Showing another one, or the main one with **Hypr + S**, swaps
  them.
- **Hypr + Shift + 3** moves a window out to workspace 3 for now. The key brings it back.
- **Hypr + Shift + S** sends a window of one of those apps back to its scratchpad. Other windows
  still go to the main scratchpad.
- An app has one home: a workspace, the main scratchpad or one custom scratchpad. Its card and
  "Pin apps" show the same thing.

The key recorder won't save a shortcut that HyprMac or macOS already uses. It says what holds
it, like "Taken by macOS: Show Spotlight search". The Keys tab and the app launcher check the
same way.

</details>

<details>
<summary><b>Float and tile rules</b></summary>
<br>

Settings → Tiling → "Float and tile rules" lists which apps, and which kinds of window inside
an app, always float or always tile. A rule for one kind of window beats a rule for its app.
Make one from the window itself with **Hypr + I**: a small panel over the focused window offers
to always float or tile all of the app's windows, always float or tile
windows whose title is or contains text you trim from this window's title (for meeting windows
whose title carries the meeting's name), or forget the rule that covers it. Windows that stay on
top of others, like picture in picture, are never tiled and need no rule.

You always win: **Hypr + T** floats or tiles a window by hand whatever the rules say, Never tile
included, and the rules leave that window alone until it closes. Only a window that can't take a
tile shakes red. When HyprMac tries to tile a new window and can't, it floats it and asks once per
app whether to always float windows like it.

An app's Open and Save panels float where the app puts them, so the tiles don't move for a window
that's gone in a few seconds. A tile rule that names the panel by title still tiles it, and
**Hypr + T** tiles one by hand.

Every other pop-up floats too, so none gets buried behind a tile: dialogs and alerts, modal or
not, Open and Save panels an app runs modally (Word's), inspector and utility palettes, and the
windows of apps that live in the menu bar, like About This Mac. They float where the app puts
them, stay in front of the tiles, and hovering doesn't focus them. Only standard windows tile.
**Hypr + T** tiles a plain dialog, but a modal dialog or a palette that sits above other windows
shakes red and stays floating. While an app's modal dialog is up, macOS keeps that app's keyboard
on the dialog, and HyprMac doesn't fight it: moving focus to another app works as usual, and
moving it to another window of the same app lands on the dialog.

</details>

<details>
<summary><b>Saved layouts</b></summary>
<br>

**Hypr + Ctrl + S** saves which workspace each tiled window is on and how each workspace is
split, across every monitor, for the displays you have connected right now. **Hypr + Ctrl + R**
puts all of it back. Restore only moves windows that are open; it doesn't reopen closed apps,
and a saved window that isn't open is skipped. A HUD like the workspace switch one says whether
the layout was saved, restored, or only partly restored.

HyprMac also saves on its own just before your displays change, and restores when you return to
a display setup it has saved. To restore at launch too, turn on "Restore saved layout at launch"
in Settings → General → Startup.

Saved layouts stay on this Mac in `~/Library/Application Support/HyprMac/layout-snapshots.json`.
The file keeps window titles so it can tell windows apart. To clear it, quit HyprMac and delete
the file, plus `layout-snapshots.json.unreadable` if it exists. Setups with the same monitor
models at the same resolutions share one saved layout, however they are arranged.

</details>

<details>
<summary><b>Config file and updates</b></summary>
<br>

Every setting, including the Hypr key itself, is in Settings. Search from the top of its
sidebar. Most are saved as JSON at
`~/Library/Application Support/HyprMac/config.json`. A config file HyprMac can't decode is
copied to `config.json.unreadable` before a save overwrites it.

HyprMac lives in the menu bar and stays out of the Dock. Settings → General → Menu bar and Dock can add a
Dock icon and pick the menu bar style. Full shows every workspace in use by number, the shown one
as a filled badge. An S in an outlined square before them means windows are parked in the
scratchpad; the square fills while the scratchpad is up. Compact shows one
workspace: the one you just switched to, then the focused window's workspace. With nothing
focused, it shows the workspace on the monitor under the pointer. The badge shows the workspace
number, or its name from Workspace names when that is one Latin letter or digit (SF Symbols has
badge symbols only for those). Any other name shows in full as text. Hidden removes the item.
Opening HyprMac again from Spotlight or Finder, or clicking its Dock icon, opens Settings.

> [!NOTE]
> In this fork the Sparkle update feed is removed — it never auto-updates. Build from source to update. The rest of this section describes upstream HyprMac.

HyprMac keeps itself up to date through Sparkle. It checks once a day and downloads a new
version in the background. A dot on the menu bar icon says one is ready, and the menu has
"Restart to update". If you don't click it, the update installs when you quit HyprMac, or once
the Mac has been idle for five minutes: HyprMac restarts and puts your workspaces back. Both
are on for a new install. Settings → General → Updates turns either one off, and a choice you
made in an older version is kept. The Accessibility permission carries over.

The Settings sidebar shows the running version and a "Check for Updates" button. When an
update is waiting, the button becomes "Show Update" or "Restart to Update". That works with the
menu bar item hidden.

Homebrew installs update the same way, so `brew upgrade` leaves HyprMac alone unless you pass
`--greedy`. A copy installed by Nix is updated by Nix.

If something else updates your copy, such as `brew upgrade --greedy`, an MDM, or a custom app
folder, turn off the in-app updater and quit and reopen HyprMac:

```bash
defaults write com.zachgray.HyprMac HyprMacUpdatesManagedExternally -bool true
```

The menu and Settings → General → Updates then show "Updates are managed by your package
manager", and the sidebar's "Check for Updates" button goes away. The Updates panel shows the
command that turns the updater back on, with a "Copy command" button:
`defaults delete com.zachgray.HyprMac HyprMacUpdatesManagedExternally`, then quit and reopen
HyprMac.

</details>

<details>
<summary><b>Build from source</b></summary>
<br>

```sh
git clone https://github.com/zacharytgray/HyprMac.git
cd HyprMac

brew install xcodegen
xcodegen generate

export DEVELOPMENT_TEAM=YOUR_TEAM_ID
xcodebuild -project HyprMac.xcodeproj -scheme HyprMac -configuration Debug \
  -derivedDataPath build DEVELOPMENT_TEAM=$DEVELOPMENT_TEAM build

cp -r build/Build/Products/Debug/HyprMac.app /Applications/
```

</details>

## Fork features

What this fork adds on top of upstream HyprMac:

- 📌 **App Rules** — Per-app tile sort order, full-height columns, focus-on-activate and sticky windows by bundle ID, Hyprland-style, on top of upstream's workspace pins
- 🧷 **Sticky Apps** — Hyprland's `pin`, extended to tiles: chosen apps follow you across the workspaces that opt in
- 🏛 **Full-Height Apps** — Per-app guarantee of a full-height column in the dwindle layout, master-layout style
- 🔗 **Linked Monitors** — Toggle: all monitors show one workspace, tiles load-balanced across screens by size
- 🪗 **Accordion Mode** — AeroSpace-style stacked layout when only the chosen screen (default: built-in) is connected, with configurable side peek; the tiled layout is kept in the background and restored when monitors return
- 🔌 **sketchybar** — Ready-made bar on upstream's status export, with workspace accent colors and clickable indicators
- 🎨 **Workspace Identity** — Per-workspace accent colors and wallpapers
- 🖥 **Screen-Sharing Toggles** — `Hypr+M` collapses the desktop onto one monitor (and back), `Hypr+A` flips accordion mode

---

### App Rules *(fork feature)*

Workspace pins are upstream's: **Settings → General → Pin apps to workspaces** (`"windowRules"` in config.json) sends an app's new windows to its workspace and takes you there, and `Hypr+R` (Retile All) moves pinned apps back. The fork adds per-app effects on top, in their own list keyed by bundle ID and modeled on Hyprland's `windowrule = <effect>, class:...`:

- **Sort priority** — keeps the app's tiles at a fixed end of the dwindle order: higher priority tiles further **top-left**, lower further **bottom-right**, 0 (default) leaves the window in plain insertion order. So `"sortPriority": -1` on Mattermost means it always ends up in the rightmost tile, no matter which order your apps opened in. (Hyprland has no native equivalent — the request was [declined upstream](https://github.com/hyprwm/Hyprland/issues/5388) — but per-class window rules are the idiomatic place for it.)
- **Focus on activate** (`"focusOnActivate": true`, the UI's "Activate") — Hyprland's `focus_on_activate` / `windowrule = activate`, per app: always honor the app's activation requests and switch to its workspace even without a click or keystroke. By default, activations of apps with no visible window are honored only when a user gesture (recent click, recent ⌘ keystroke, or a launcher as the previous app) proves intent — a terminal self-raising when a background job prints must not yank the workspace. Set this on your browser so a URL opened from another app (an SSO login from the terminal, e.g.) still takes you there.
- **Sticky** (`"sticky": true`) — Hyprland's `windowrule = pin` ("show it on all workspaces"), per app. The app's windows follow you across every workspace that opts in; see [Sticky Apps](#sticky-apps-fork-feature) below.
- **Full height** (`"fullHeight": true`) — the app's tiles always span the full tiled height. Hyprland's dwindle has no per-window equivalent (its `split_width_multiplier` and `preserve_split` are global); the semantics come from Hyprland's **master layout**, where a master window is a full-height column and slaves stack beside it. See [Full-Height Apps](#full-height-apps-fork-feature).
- **No fake click** (`"noSyntheticClick": true`) — never post a synthesized click into the app to force activation under focus-follows-mouse. Remote desktops, VMs and games forward mouse input; common clients (Citrix, Microsoft Remote Desktop, VMware, Parallels, VNC…) are blocked by default.

Configure in **Settings → Layout → App Rules** (app picker, per-rule checkboxes, sort stepper), or directly in `~/Library/Application Support/HyprMacExperiments/config.json`:

```json
"windowRules": [
  { "bundleID": "com.mitchellh.ghostty", "workspace": 2 },
  { "bundleID": "dev.zed.Zed",           "workspace": 2 }
],
"experimentsAppRules": [
  { "bundleID": "dev.zed.Zed",           "sortPriority": 1 },
  { "bundleID": "Mattermost.Desktop",    "sortPriority": -1, "sticky": true, "fullHeight": true },
  { "bundleID": "app.zen-browser.zen",   "sticky": true, "fullHeight": true, "focusOnActivate": true }
],
"stickyWorkspaces": [1, 2, 3]
```

Find an app's bundle ID with `mdls -name kMDItemCFBundleIdentifier -r /Applications/App.app`.

Semantics:

- Sort priority is enforced on **every membership change** (a window opens or is discovered) and immediately when you edit a rule. It reorders only which window sits in which tile — tree shape and split ratios stay put. Equal-priority windows keep their relative order, so manual swaps between unruled windows survive; a swap that violates a priority is undone the next time a window opens.
- "Never tile" (excluded) apps always float.
- A pinned app that closes and reopens its window under a recycled window id (Teams-style) stays on its pinned workspace.
- Before the v0.17 sync the fork kept these effects inside `windowRules` entries. The first launch of a newer build moves them to `experimentsAppRules` and keeps the pins in `windowRules`; the `silent` flag is gone (upstream's pins always take you along).

---

### Sticky Apps *(fork feature)*

Hyprland's `pin` (`windowrule = pin` / the `pin` dispatcher) shows a window "on all workspaces" — but only floating windows, and always on every workspace of the monitor. HyprMac adapts the idea in two ways: sticky works for **tiled** windows too, and **workspaces opt in** individually, so a chat client and a browser can ride along on your working workspaces while a presentation or focus workspace stays clean.

- Mark the app **Sticky** in Settings → Layout → App Rules (`"sticky": true`; no workspace pin needed).
- Tick **Sticky** on each workspace that should show sticky apps in Settings → Layout → Workspaces (`"stickyWorkspaces": [1, 2, 3]`). Nothing happens until at least one workspace opts in.

Semantics:

- A sticky window is a member of exactly one workspace at a time and is **carried** into the workspace being shown on its monitor, if that workspace opts in. The carried tile is removed from the workspace it leaves and inserted into the new one's layout — sort priority applies, so `"sortPriority": -1` keeps Mattermost in the rightmost tile everywhere. Its former slot on the old workspace collapses; when you come back, the tile is re-inserted.
- Switching to a workspace that does **not** opt in hides sticky windows like any other window. The next switch to an opted-in workspace on that monitor brings them back.
- Sticky windows stay on their monitor: workspaces are statically anchored, and a sticky window on the left screen's workspaces never jumps to the right screen. With linked monitors the workspace spans all screens and the balancer decides which screen the tile lands on.
- Explicit moves still work — `Hypr+Shift+N` sends a sticky window to workspace N (even a non-opt-in one) and it stays there until an opt-in workspace is shown on that monitor.
- Floating sticky windows keep their frame and simply stay put across switches (Hyprland's exact behavior).
- Capacity is respected: if the target workspace is already at its dwindle depth, the sticky tile stays behind (hidden) rather than being auto-floated.
- Editing a rule or the opt-in list, "Retile All", startup, and monitor changes all run a reconcile that carries sticky windows onto the currently visible opted-in workspaces.
- After a switch, focus goes to the workspace's own windows first — the sticky app was already in front of you.

---

### Full-Height Apps *(fork feature)*

Dwindle's spiral alternates split axes, so the second window on a wide screen gets cut in half the moment a third one opens. For a browser or a chat client you usually want a column that keeps its full height no matter what opens next. Hyprland's dwindle has nothing per window for this; its master layout does (the master area is a full-height column, `orientation = left`, slaves stacked beside it), and so does its scrolling layout (every window is a column). HyprMac takes the master semantics and makes them a per-app window rule: **Full height** in Settings → Layout → App Rules, or `"fullHeight": true`.

How it works inside the BSP tree:

- A full-height tile only ever splits **left | right**. A new window opening "into" it lands beside it, never below it.
- Every split above a full-height tile is **column-locked**: it always divides left | right, whatever the aspect ratio says and whatever `togglesplit` asks for. So with Zen and Mattermost both full height, three windows give three columns; a fourth stacks under the third, never under Zen or Mattermost.
- A full-height window that opens into an existing layout prefers a slot that is already a column (shallowest first) so it does not pry open someone else's stack.
- The lock follows the window, not the slot: close or swap the window away and the column is released on the same pass, and dwindle stacking resumes there.
- Column widths follow the usual split ratios (50 % for the first column, 25 % for the next, and so on); drag-resize a boundary to change them, the resize sticks like any other.
- Combine with a **sort priority** so the column stays at a screen edge; without one, a full-height window still gets a column, just wherever it opened.
- Depth still applies: the max-splits cap is unchanged, and if a full-height column would push the layout past it the window auto-floats like any other overflow.

---

### Linked Monitors *(fork feature)*

Hyprland (like HyprMac's default) binds each workspace to one monitor and [declined](https://github.com/hyprwm/Hyprland/issues/747) a spanning mode — this toggle is a fork experiment. **Settings → Layout → Per-Monitor Settings → Link monitors** (shown with 2+ screens; machine-local, never iCloud-synced):

- All enabled monitors show the **same workspace**; switching workspaces flips every screen at once, and `Hypr+1…9` gives nine spanning workspaces.
- A tile always lives wholly on one screen — nothing ever straddles the border. The workspace's tiles form one left-to-right strip cut into per-screen chunks: with two equal screens, 1 window → screen 1; 2 → one each; 3 → 2+1; 4 → 2+2. Unequal screens (say an ultrawide next to a 4:3) balance proportionally to usable area, capped by each screen's max-splits depth.
- App sort priorities span the whole strip: highest priority = leftmost tile of the leftmost screen, lowest = rightmost tile of the rightmost screen.
- Each screen keeps its own BSP tree, so gaps, padding, per-monitor max splits, resizes, and toggled splits all behave exactly as unlinked.
- **Moving tiles between screens**: drag a tile onto the other screen, or press `Hypr+Ctrl+←/→`. The tile joins that screen (at the drop point, or on the side facing the screen it came from) and the other screen gives it up, so 2+2 becomes 3+1. That split is kept for the workspace: later retiles don't rebalance it, and a new window joins the screen of the tile before it in the strip. A screen at its max-splits depth refuses the move with the red shake. `Hypr+R` (Retile All) and toggling linked mode go back to the area split; the split also isn't kept across a restart. A floater moved with `Hypr+Ctrl+←/→` is carried to the other screen at the same relative position.
- Toggling runs the same reconcile as a monitor connect/disconnect: workspaces remap, trees migrate, hidden windows re-park. Unlinking restores static anchoring.

Known limits: keyboard swap (`Hypr+Shift+arrow`) stays within one screen; capacity checks for workspace pins consider only the leftmost screen.

---

### sketchybar *(fork feature)*

The bar runs on upstream's status export (`docs/status-bar.md`): HyprMac writes
`state.json` on every change and runs a hook, and a click opens a link. The fork adds
each workspace's accent `color` to `state.json`, counts native-fullscreen windows on
their workspace, and registers its own link scheme, `hyprmac-experiments://`, so links
never reach the stock app installed beside it.

[`examples/sketchybar/`](examples/sketchybar/) has a ready-made integration: workspace indicators with per-workspace app icons (AeroSpace-setup parity), clickable to switch, highlighted in each workspace's accent color.

### Workspace Colors & Wallpapers *(fork feature)*

Settings → Layout → Workspaces assigns each workspace an accent color and a wallpaper. The color tints the focus border while that workspace is focused and is written to `state.json` for status bars; the wallpaper swaps in per monitor the instant the workspace is shown (Hyprland needs hyprpaper + an IPC script for this — macOS lets HyprMac do it natively via `NSWorkspace.setDesktopImageURL`).

Picking a wallpaper auto-derives the workspace's accent color from the image — the dominant hue, lifted into a vivid border-ready tone. Near-monochrome images keep the current color, and the guess can always be overridden with the color picker.

Space for a status bar is upstream's per-monitor edge padding: Settings → Layout → Per-Monitor Settings → Edge padding (e.g. top = 34 for sketchybar).

---

## The reality of macOS

macOS was not built to let other apps manage its windows, and every tiling window manager on the
Mac is working against that. Some apps push back, and now and then a window will insist on doing
its own thing. HyprMac is in active development and very usable day to day. When something
misbehaves, [open an issue](https://github.com/zacharytgray/HyprMac/issues) and tell me about it.

When a window misbehaves, these usually fix it:

- <kbd>Hypr</kbd> + <kbd>I</kbd> sets a permanent float or tile rule for that app, or for that kind
  of window.
- <kbd>Hypr</kbd> + <kbd>T</kbd> floats or tiles just that window.
- <kbd>Hypr</kbd> + <kbd>Shift</kbd> + <kbd>T</kbd> focuses a floating window, and cycles through
  them when pressed again.
- <kbd>Hypr</kbd> + <kbd>R</kbd> retiles everything.

## Why I built it

I use Hyprland on Linux and wanted the same workflow on my Mac. Reaching for the mouse to find a
window is a small cost paid hundreds of times a day, so I built HyprMac to remove it. I rely on
it every day.

## Docs

- [Architecture](docs/architecture.md): subsystems, ownership rules, threading
- [Tiling algorithm](docs/tiling-algorithm.md): BSP dwindle, smart insert, two-pass layout
- [Keybinds and actions](docs/keybinds-and-actions.md): the `Action` enum and its JSON schema
- [Status bars](docs/status-bar.md): `state.json`, the change hook and `hyprmac://` links for sketchybar, turned on by hand in `monitor-config.json`
- [Control from other apps](docs/external-control.md): `hyprmac://action/…` links for BetterTouchTool, Raycast and scripts
- [Nix and Home Manager](docs/nix.md): flake package, overlay, and declarative `programs.hyprmac` setup on macOS
- [Debugging](docs/debugging.md): Console filters, verbose logging, common recipes
- [Release pipeline](docs/release.md): how a release is built, signed, and published

## Contributing

Bug reports, ideas, and pull requests are all welcome. Before you open a pull request, run the
test gate:

```sh
./scripts/test-isolated.sh --debug-variant
```

## Inspired by

- [Hyprland](https://hyprland.org): the Wayland compositor this project takes after
- [yabai](https://github.com/asmvik/yabai): macOS tiling window manager
- [AeroSpace](https://github.com/nikitabobko/AeroSpace): Swift tiling window manager with virtual workspaces
- [Amethyst](https://github.com/ianyh/Amethyst): macOS tiling window manager
- [skhd](https://github.com/asmvik/skhd): hotkey daemon

## License

[MIT](LICENSE)

[site]: https://hyprmac.app
[demo]: https://hyprmac.app/hyprmac-demo-github.mp4
[try]: https://hyprmac.app/#try
[dmg]: https://github.com/zacharytgray/HyprMac/releases/latest/download/HyprMac.dmg
[releases]: https://github.com/zacharytgray/HyprMac/releases
[stargazers]: https://github.com/zacharytgray/HyprMac/stargazers
[badge-release]: https://img.shields.io/github/v/release/zacharytgray/HyprMac?style=flat-square&label=release&labelColor=181a20&color=56d8f0
[badge-downloads]: https://img.shields.io/github/downloads/zacharytgray/HyprMac/total?style=flat-square&label=downloads&labelColor=181a20&color=56d8f0
[badge-stars]: https://img.shields.io/github/stars/zacharytgray/HyprMac?style=flat-square&label=stars&labelColor=181a20&color=56d8f0
[badge-macos]: https://img.shields.io/badge/macOS-13%2B-56d8f0?style=flat-square&labelColor=181a20
[badge-license]: https://img.shields.io/github/license/zacharytgray/HyprMac?style=flat-square&label=license&labelColor=181a20&color=56d8f0
