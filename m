From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: fix build on Darwin
Date: Wed, 16 Feb 2022 02:44:48 +0000
Message-ID: <160252.c1041038250@nixpkgs.nixlore.dev>
In-Reply-To: <160252@nixpkgs.nixlore.dev>
References: <160252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160252#issuecomment-1041038250
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 160252` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  60 packages marked as broken and skipped:

- almanah
- aravis
- balsa
- contrast
- cozy
- font-manager
- gnome-podcasts
- gnome-recipes
- gnome-text-editor
- gnome.nautilus-python
- gnucash
- gnvim
- gnvim-unwrapped
- gtkd
- gtkmm4
- jpsxdec
- kicad-small
- kicad-unstable-small
- luakit
- mate.atril
- mate.mate-user-guide
- metadata-cleaner
- mopidy-musicbox-webclient
- mousai
- newsflash
- nheko
- nyxt
- onboard
- pdfpc
- picard
- poedit
- pragha
- python310Packages.kicad
- python310Packages.wxPython_4_1
- python39Packages.kicad
- python39Packages.wxPython_4_1
- quodlibet
- quodlibet-full
- quodlibet-without-gst-plugins
- quodlibet-xine
- quodlibet-xine-full
- radiotray-ng
- recapp
- rednotebook
- run-scaled
- setzer
- skytemple
- surf
- timeline
- vimix-gtk-themes
- webkitgtk
- webkitgtk_4_1
- whitesur-gtk-theme
- wike
- wine64
- wine64Packages.full
- wine64Packages.stableFull
- wine64Packages.stagingFull
- wine64Packages.unstableFull
- yaxg

  9 packages failed to build:

- gssdp-tools
- mopidy-jellyfin
- mopidy-spotify-tunigo
- mopidy-youtube
- mopidy-ytmusic
- pithos
- python310Packages.kivy
- qutebrowser
- rpiplay

  21 packages built:

- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gtk4
- gtksourceview5
- mopidy-iris
- mopidy-local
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
- netease-cloud-music-gtk
- python39Packages.kivy
- sayonara
- termplay
