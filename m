From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gstreamer-good: support cross-compilation
Date: Wed, 01 Jun 2022 09:32:49 +0000
Message-ID: <175647.c1143362650@nixpkgs.nixlore.dev>
In-Reply-To: <175647@nixpkgs.nixlore.dev>
References: <175647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175647#issuecomment-1143362650
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 175647` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- gnome-podcasts
- luakit
- mopidy-local
- mopidy-musicbox-webclient
- mopidy-scrobbler
- newsflash
- pdfpc
- pithos
- qutebrowser
- rpiplay
- sayonara
- uxplay

  20 packages failed to build:

- mopidy
- mopidy-iris
- mopidy-jellyfin
- mopidy-moped
- mopidy-mopify
- mopidy-mpd
- mopidy-mpris
- mopidy-muse
- mopidy-podcast
- mopidy-somafm
- mopidy-soundcloud
- mopidy-subidy
- mopidy-tunein
- mopidy-youtube
- mopidy-ytmusic
- netease-cloud-music-gtk
- python310Packages.kivy
- python39Packages.kivy
- termplay
- wine64Packages.stagingFull

  8 packages built:

- aravis
- ezstream
- gst_all_1.gst-plugins-good
- libshout
- mpd
- mpd-small
- pidgin
- purple-matrix
