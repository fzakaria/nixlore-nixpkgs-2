From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaacs: 0.11.1 -> 0.12.0
Date: Sun, 13 Dec 2026 09:26:32 +0000
Message-ID: <601732.c7669733778@nixpkgs.nixlore.dev>
In-Reply-To: <601732@nixpkgs.nixlore.dev>
References: <601732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601732#issuecomment-7669733778
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601732`
Commit: [`a577edd46851a27cedc7693a92c4186f5a92fdd3`](https://github.com/NixOS/nixpkgs/commit/a577edd46851a27cedc7693a92c4186f5a92fdd3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a577edd46851a27cedc7693a92c4186f5a92fdd3..pull/601732/head))
Merge: [`bed302a3e811bae750c6ee4aacf53fb661477aa8`](https://github.com/NixOS/nixpkgs/commit/bed302a3e811bae750c6ee4aacf53fb661477aa8)

Triggered by @iamanaws (78835633)
Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/49083732405/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- ideamaker
- kphotoalbum
:white_check_mark: 85 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- cat9-wrapped
- cantata
- durden-wrapped
- eaglemode
- gemrb
- gopro-tool
- kdePackages.elisa
- kdePackages.kasts
- kdePackages.phonon-vlc
- libaacs
- libbluray-full
- libvlc
- libvlcpp
- ctune
- mfaomp
- obs-studio
- megaglest
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-aitum-stream-suite
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.obs-bilibili-stream
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- prio-wrapped
- pympress
- python313Packages.python-vlc
- python314Packages.python-vlc
- castero
- vlc
- reaper
- xarcan
- vlc-bittorrent
- obs-studio-plugins.obs-vkcapture

---
### `aarch64-linux`
:x: 1 package failed to build:

- kphotoalbum
:white_check_mark: 83 packages built:

- arcan
- arcan-wrapped
- arcan-all-wrapped
- cat9-wrapped
- cantata
- durden-wrapped
- eaglemode
- gemrb
- gopro-tool
- kdePackages.elisa
- kdePackages.kasts
- kdePackages.phonon-vlc
- libaacs
- libbluray-full
- libvlc
- libvlcpp
- ctune
- mfaomp
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-aitum-stream-suite
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-bilibili-stream
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- megaglest
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- prio-wrapped
- obs-studio-plugins.obs-shaderfilter
- python313Packages.python-vlc
- python314Packages.python-vlc
- pympress
- vlc
- vlc-bittorrent
- xarcan
- reaper
- castero

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- libaacs
- libbluray-full
