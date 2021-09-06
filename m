From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] imake: do not skip Linux* vendor definitions
Date: Mon, 06 Sep 2021 08:39:03 +0000
Message-ID: <135414.r746971771@nixpkgs.nixlore.dev>
In-Reply-To: <135414@nixpkgs.nixlore.dev>
References: <135414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135414#pullrequestreview-746971771
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 135414` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- spark

  2 packages failed to build:

- python38Packages.cnvkit
- python39Packages.cnvkit

  82 packages built:

- R
- Xaw3d
- adapta-gtk-theme
- asciidoc-full
- asciidoc-full-with-plugins
- btrbk
- caffeine-ng
- cernlib
- chrome-gnome-shell
- clevis
- collectd
- collectd-data
- dblatexFull
- diffoscope
- disorderfs
- gbsplay
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gv
- rep (kakounePlugins.rep)
- larswm
- libvmi
- luksmeta
- lwm
- mlvwm
- nas
- nx-libs
- oneko
- pantheon.elementary-session-settings
- phosh
- postgresql11Packages.plr
- postgresql12Packages.plr
- postgresqlPackages.plr (postgresql13Packages.plr)
- python38Packages.rpy2
- python39Packages.rpy2
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- qubes-core-vchan-xen
- rstudio
- rstudioWrapper
- sage
- sageWithDoc
- skribilo
- spring
- springLobby
- tang
- tightvnc
- tkgate
- transfig
- udiskie
- vimix-gtk-themes
- vncrec
- whitesur-gtk-theme
- x11_ssh_askpass
- x11docker
- x2goclient
- x2goserver
- x2x
- xautolock
- xbrightness
- xcruiser
- xearth
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- xen-light (xenPackages.xen-light ,xenPackages.xen_4_10-light ,xen_4_10-light)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_10-slim ,xen_4_10-slim)
- xfig
- xlife
- xmountains
- xorg.imake
- xskat
- xsok
- xspim
- xvkbd
- xxgdb
- xxkb
- xzoom

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
