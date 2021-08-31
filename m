From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.60 -> 5.61
Date: Tue, 31 Aug 2021 21:59:10 +0000
Message-ID: <136218.c909674137@nixpkgs.nixlore.dev>
In-Reply-To: <136218@nixpkgs.nixlore.dev>
References: <136218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136218#issuecomment-909674137
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136218` at c93de5d1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- googleearth-pro
- linuxKernel.packages.hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_latest.xpadneo
- odpdown
- termplay

  1 package failed to build:

- gnokii <https://gist.github.com/871aeb995551ecf9caf409b4e8aa3d4f>

  758 packages skipped due to time constraints:

- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- alfis
- almanah
- anydesk
- apostrophe
- appgate-sdp
- aravis
- arc-theme
- areca
- ...

  45 packages built successfully:

- bluetooth_battery
- bluez (bluez5)
- cinnamon.cinnamon-desktop
- cwiid
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- idasen (python39Packages.idasen)
- libnma
- libproxy
- linuxKernel.packages.linux_4_14.xpadneo
- linuxPackages_4_14_hardened.xpadneo (linuxKernel.packages.linux_4_14_hardened.xpadneo)
- linuxPackages_4_19_hardened.xpadneo (linuxKernel.packages.linux_4_19_hardened.xpadneo)
- linuxKernel.packages.linux_4_4.xpadneo
- linuxKernel.packages.linux_4_9.xpadneo
- linuxPackages.xpadneo (linuxKernel.packages.linux_5_10.xpadneo)
- linuxPackages_latest.xpadneo (linuxKernel.packages.linux_5_13.xpadneo)
- linuxKernel.packages.linux_5_4.xpadneo
- linuxPackages_xanmod.xpadneo (linuxKernel.packages.linux_xanmod.xpadneo)
- linuxPackages_zen.xpadneo (linuxKernel.packages.linux_zen.xpadneo)
- networkmanager
- networkmanager_dmenu
- obex_data_server
- obexfs
- obexftp
- openobex
- pipewire
- pulseaudio
- pulseaudio-ctl
- python38Packages.bt-proximity
- python38Packages.ds4drv
- python38Packages.pulsectl
- python38Packages.pybluez
- python39Packages.bleak
- python39Packages.bt-proximity
- python39Packages.ds4drv
- python39Packages.pulsectl
- python39Packages.pybluez
- python39Packages.pykulersky
- python39Packages.pyzerproc
- redfang
- ubertooth
- undistract-me
- urserver
- wiiuse
- xwiimote

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
