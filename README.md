# recording-status.sh

A lightweight Waybar custom module script that displays the current screen recording status using `wf-recorder`.

## Overview

This script checks whether `wf-recorder` is actively running and outputs a JSON payload formatted for Waybar's custom module protocol. It shows a `REC` indicator when a recording is in progress, and stays silent when idle.

## Requirements

- [`wf-recorder`](https://github.com/ammen99/wf-recorder) — Wayland screen recorder
- [`waybar`](https://github.com/Alexays/Waybar) — Wayland status bar

## Installation

1. Copy the script to a location of your choice:

   ```bash
   cp recording-status.sh ~/.config/waybar/scripts/recording-status.sh
   ```

2. Make it executable:

   ```bash
   chmod +x ~/.config/waybar/scripts/recording-status.sh
   ```

## Waybar Configuration

Add the following to your `~/.config/waybar/config`:

```json
  "custom/recording": {
    "exec": "~/.config/waybar/scripts/[recording-status.sh](http://recording-status.sh)",
    "return-type": "json",
    "interval": 1,
    "format": " {text}",
    "hide-empty-text": true,
    "tooltip": true
  },
```

Then include `"custom/recording-status"` in your bar's `modules-left`, `modules-center`, or `modules-right` array.

## Styling

You can style the module in your `~/.config/waybar/style.css` using the `class` values emitted by the script:

```css
#custom-screenrecording-indicator.active {
  color: #a55555;
}

#custom-voxtype {
  min-width: 12px;
  margin: 0 0 0 7.5px;
}

#custom-voxtype.recording {
  color: #a55555;
}

#custom-idle-indicator.active,
#custom-notification-silencing-indicator.active {
  color: #a55555;
}
```

