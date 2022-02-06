From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-next] wip: gst_all_1.*: fix builds
Date: Sun, 06 Feb 2022 20:44:57 +0000
Message-ID: <158280.c1030910864@nixpkgs.nixlore.dev>
In-Reply-To: <158280@nixpkgs.nixlore.dev>
References: <158280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158280#issuecomment-1030910864
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 158280` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  28 packages marked as broken and skipped:

- balsa
- birdfont
- font-manager
- gnome-podcasts
- gnvim
- gnvim-unwrapped
- kicad
- kicad-small
- kicad-unstable
- kicad-unstable-small
- lispPackages.cl-webkit2
- lispPackages.nyxt
- luakit
- mopidy-musicbox-webclient
- newsflash
- pdfpc
- python310Packages.kicad
- python310Packages.wxPython_4_1
- python39Packages.kicad
- python39Packages.wxPython_4_1
- qutebrowser
- rednotebook
- sayonara
- setzer
- timeline
- webkitgtk
- webkitgtk_4_1
- wike

  30 packages failed to build:

- gssdp-tools
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gtk4
- gtksourceview5
- mopidy
- mopidy-iris
- mopidy-jellyfin
- mopidy-local
- mopidy-moped
- mopidy-mopify
- mopidy-mpd
- mopidy-mpris
- mopidy-muse
- mopidy-podcast
- mopidy-scrobbler
- mopidy-somafm
- mopidy-soundcloud
- mopidy-subidy
- mopidy-tunein
- mopidy-youtube
- mopidy-ytmusic
- netease-cloud-music-gtk
- pithos
- python310Packages.kivy
- python39Packages.kivy
- rpiplay
- termplay
- wrapGAppsHook4

  2 packages built:

- abseil-cpp_202111
- webrtc-audio-processing_1
