From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: fix x11 support on darwin
Date: Thu, 29 Jun 2023 19:32:49 +0000
Message-ID: <240547.c1613688931@nixpkgs.nixlore.dev>
In-Reply-To: <240547@nixpkgs.nixlore.dev>
References: <240547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240547#issuecomment-1613688931
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 240547` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  29 packages marked as broken and skipped:

- almanah
- balsa
- cdogs-sdl
- mate.marco
- mate.mate-control-center
- mate.mate-indicator-applet
- mate.mate-media
- mate.mate-netbook
- mate.mate-notification-daemon
- mate.mate-panel
- mate.mate-power-manager
- mate.mate-screensaver
- mate.mate-settings-daemon
- mate.mate-settings-daemon-wrapped
- mate.mate-user-share
- mate.mate-utils
- mojave-gtk-theme
- onboard
- onboard.dist
- quodlibet-full
- quodlibet-full.dist
- quodlibet-full.doc
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc
- sitespeed-io
- synapse
- vimix-gtk-themes
- whitesur-gtk-theme

  1 package failed to build:

- rnnoise-plugin

  20 packages built:

- evolution-data-server (gnome.evolution-data-server)
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev (gnome.evolution-data-server.dev)
- folks
- folks.dev
- folks.devdoc
- fontforge-gtk
- gnome.gnome-calendar
- gtk3-x11
- gtk3-x11.dev
- gtk3-x11.devdoc
- gtkcord4
- keybinder3
- libcanberra-gtk3
- libcanberra-gtk3.dev
- libcryptui
- mate.libmatekbd
- pizarra
- xsnow
