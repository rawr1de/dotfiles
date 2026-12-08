#!/usr/bin/env bash

OUTPUT=""

# ── Playback & Volume ─────────────────────────────────────────────────────────
OUTPUT+="► PLAYBACK & VOLUME | \n"
OUTPUT+="══════════════════════ | ══════════════════════\n"
OUTPUT+="Space / c | Play / Pause\n"
OUTPUT+="x | Play / Restart Track\n"
OUTPUT+="v | Stop\n"
OUTPUT+="z | Previous Track\n"
OUTPUT+="b | Next Track\n"
OUTPUT+="u / Left | Seek -5s (Common)\n"
OUTPUT+="o / Right | Seek +5s\n"
OUTPUT+=", / . | Seek -1m / +1m\n"
OUTPUT+="- / = | Volume Down / Up (-10% / +10%)\n"
OUTPUT+="0 | Volume 100%\n"

# ── Playback Modes ────────────────────────────────────────────────────────────
OUTPUT+="\n | \n"
OUTPUT+="► PLAYBACK MODES | \n"
OUTPUT+="══════════════════════ | ══════════════════════\n"
OUTPUT+="s | Toggle Shuffle\n"
OUTPUT+="r | Toggle Repeat\n"
OUTPUT+="Ctrl+r | Toggle Repeat Current Track\n"
OUTPUT+="m | Cycle Play Mode (All / Artist / Album)\n"
OUTPUT+="f | Toggle Follow Current Track\n"

# ── Navigation (Custom + Default) ─────────────────────────────────────────────
OUTPUT+="\n | \n"
OUTPUT+="► NAVIGATION | \n"
OUTPUT+="══════════════════════ | ══════════════════════\n"
OUTPUT+="i / Up | Move Up\n"
OUTPUT+="k / Down | Move Down\n"
OUTPUT+="j | Toggle / Expand (Common) | Parent Dir (Browser)\n"
OUTPUT+="l | Next Pane (Library) | Open / Activate (Browser)\n"
OUTPUT+="Tab | Switch Panes\n"
OUTPUT+="Enter | Play / Activate Selected\n"
OUTPUT+="y | Jump to Currently Playing Track\n"
OUTPUT+="u | Update / Refresh View (Browser)\n"
OUTPUT+="g / G | Jump to Top / Bottom\n"
OUTPUT+="/ / ? | Search Forward / Backward\n"
OUTPUT+="n / N | Next / Previous Search Match\n"

# ── Views ─────────────────────────────────────────────────────────────────────
OUTPUT+="\n | \n"
OUTPUT+="► VIEWS | \n"
OUTPUT+="══════════════════════ | ══════════════════════\n"
OUTPUT+="1 | Library (Tree View)\n"
OUTPUT+="2 | Sorted Library\n"
OUTPUT+="3 | Playlist\n"
OUTPUT+="4 | Play Queue\n"
OUTPUT+="5 | File Browser\n"
OUTPUT+="6 | Filters\n"
OUTPUT+="7 | Settings & Keybinds\n"

# ── Library, Queue & Utilities ────────────────────────────────────────────────
OUTPUT+="\n | \n"
OUTPUT+="► LIBRARY & QUEUE | \n"
OUTPUT+="══════════════════════ | ══════════════════════\n"
OUTPUT+="a | Add to Library (from Browser)\n"
OUTPUT+="e / E | Append / Prepend to Play Queue\n"
OUTPUT+="D / Del | Remove Selected Item\n"
OUTPUT+="q | Quit\n"

# ── Pipe to Fuzzel ────────────────────────────────────────────────────────────
echo -e "$OUTPUT" | column -t -s '|' | \
    fuzzel --dmenu \
           --lines 25 \
           --width 100 \
           --prompt "  CMUS Keybinds ❯ "
