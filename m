From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Inline more of the static overlay
Date: Mon, 04 Jan 2021 11:08:19 +0000
Message-ID: <108350.c753912712@nixpkgs.nixlore.dev>
In-Reply-To: <108350@nixpkgs.nixlore.dev>
References: <108350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108350#issuecomment-753912712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108350` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

26 packages marked as broken and skipped:

- contrast
- crowbar
- fractal
- gnome-podcasts
- gnome3.gedit
- gscan2pdf
- jellyfin-mpv-shim
- kodiPlugins.inputstream-adaptive
- kodiPlugins.joystick
- kodiPlugins.pvr-hdhomerun
- kodiPlugins.pvr-hts
- kodiPlugins.pvr-iptvsimple
- kodiPlugins.steam-controller
- kodiPlugins.vfs-libarchive
- kodiPlugins.vfs-sftp
- malcontent-ui
- newsflash
- python37Packages.py3status
- python37Packages.pyslurm
- python38Packages.py3status
- python38Packages.pyslurm
- python39Packages.py3status
- python39Packages.pyslurm
- run-scaled
- virtscreen
- yaxg

  15 packages failed to build and are new build failures:

- flent: log https://hastebin.com/raw/huyudunuwi <https://hastebin.com/raw/huyudunuwi>
- libdazzle: log https://hastebin.com/raw/bojogoloya <https://hastebin.com/raw/bojogoloya>
- (gnome3.libdazzle): log https://hastebin.com/raw/bojogoloya <https://hastebin.com/raw/bojogoloya>
- i3: log https://hastebin.com/raw/hadabupugi <https://hastebin.com/raw/hadabupugi>
- i3-balance-workspace: log https://hastebin.com/raw/hadabupugi <https://hastebin.com/raw/hadabupugi>
- powerline: log https://hastebin.com/raw/hadabupugi <https://hastebin.com/raw/hadabupugi>
- (python38Packages.powerline): log https://hastebin.com/raw/hadabupugi <https://hastebin.com/raw/hadabupugi>
- python37Packages.i3ipc: log https://hastebin.com/raw/hadabupugi <https://hastebin.com/raw/hadabupugi>
- python37Packages.powerline: log https://hastebin.com/raw/hadabupugi <https://hastebin.com/raw/hadabupugi>
- python37Packages.pywebview: log https://hastebin.com/raw/jeviquheco <https://hastebin.com/raw/jeviquheco>
- python38Packages.i3ipc: log https://hastebin.com/raw/jeviquheco <https://hastebin.com/raw/jeviquheco>
- python38Packages.pywebview: log https://hastebin.com/raw/rusaluxozi <https://hastebin.com/raw/rusaluxozi>
- python39Packages.i3ipc: log https://hastebin.com/raw/rusaluxozi <https://hastebin.com/raw/rusaluxozi>
- python39Packages.powerline: log https://hastebin.com/raw/rusaluxozi <https://hastebin.com/raw/rusaluxozi>
- python39Packages.pywebview: log https://hastebin.com/raw/ketagukize <https://hastebin.com/raw/ketagukize>

12 packages built:

- deco
- girara
- python37Packages.dogtail
- python38Packages.dogtail
- python39Packages.dogtail
- tightvnc
- xorg.xauth
- xorg.xdpyinfo
- xorg.xinit
- xquartz
- xvfb_run
- zathura
