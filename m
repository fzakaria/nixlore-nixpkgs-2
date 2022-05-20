From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: pull fix pending upstream inclusion for gcc-13 support
Date: Fri, 20 May 2022 16:57:08 +0000
Message-ID: <173714.c1133122951@nixpkgs.nixlore.dev>
In-Reply-To: <173714@nixpkgs.nixlore.dev>
References: <173714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173714#issuecomment-1133122951
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 173714` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- cloudcompare
- linuxKernel.packages.hardkernel_4_14.sysdig
- linuxKernel.packages.linux_4_9.sysdig
- linuxPackages_hardkernel_latest.sysdig
- python310Packages.tiledb
- python39Packages.tiledb

  1 package blacklisted:

- appimage-run-tests

  10 packages failed to build:

- houdini
- linuxPackages_4_14_hardened.sysdig (linuxKernel.packages.linux_4_14_hardened.sysdig)
- linuxPackages_4_19_hardened.sysdig (linuxKernel.packages.linux_4_19_hardened.sysdig)
- linuxPackages_5_4_hardened.sysdig (linuxKernel.packages.linux_5_4_hardened.sysdig)
- luxcorerender
- openimagedenoise_1_2_x
- openvino
- openxray
- python310Packages.openvino
- python39Packages.openvino

  137 packages built:

- Sylk
- altair
- anki-bin
- anytype
- appimage-run
- apple-music-electron
- beekeeper-studio
- betterdiscord-installer
- blender
- bloomrpc
- bottles
- bowtie2
- buttercup-desktop
- caprine-bin
- chrysalis
- cider
- cozy-drive
- crypto-org-wallet
- davinci-resolve
- devdocs-desktop
- easyeffects
- electron-mail
- electronplayer
- elmerfem
- embree
- embree2
- firefly-desktop
- flexoptix-app
- fspy
- grass
- hepmc3
- heroic
- horizon-eda
- ikos
- inkcut
- inkscape-extensions.inkcut
- irccloud
- itch
- itch-setup
- joplin-desktop
- keeweb
- kodiPackages.steam-launcher
- lbry
- ledger-live-desktop
- lens
- linuxKernel.packages.linux_4_14.sysdig
- linuxKernel.packages.linux_4_19.sysdig
- linuxKernel.packages.linux_5_10.sysdig
- linuxPackages_5_10_hardened.sysdig (linuxKernel.packages.linux_5_10_hardened.sysdig)
- linuxPackages.sysdig (linuxKernel.packages.linux_5_15.sysdig)
- linuxPackages_hardened.sysdig (linuxPackages_5_15_hardened.sysdig)
- linuxPackages_latest.sysdig (linuxKernel.packages.linux_5_17.sysdig)
- linuxPackages_5_17_hardened.sysdig (linuxKernel.packages.linux_5_17_hardened.sysdig)
- linuxKernel.packages.linux_5_4.sysdig
- linuxPackages_latest-libre.sysdig (linuxKernel.packages.linux_latest_libre.sysdig)
- linuxPackages-libre.sysdig (linuxKernel.packages.linux_libre.sysdig)
- linuxPackages_lqx.sysdig (linuxKernel.packages.linux_lqx.sysdig)
- linuxPackages_testing_bcachefs.sysdig (linuxKernel.packages.linux_testing_bcachefs.sysdig)
- linuxPackages_xanmod.sysdig (linuxKernel.packages.linux_xanmod.sysdig)
- linuxPackages_xanmod_latest.sysdig (linuxKernel.packages.linux_xanmod_latest.sysdig)
- linuxPackages_zen.sysdig (linuxKernel.packages.linux_zen.sysdig)
- losslesscut-bin
- lunar-client
- lutris
- marktext
- mathpix-snipping-tool
- minigalaxy
- mirtk
- mobilecoin-wallet
- molotov
- mycrypto
- neo4j-desktop
- notable
- notion-app-enhanced
- nuclear
- octant-desktop
- opencascade
- openimagedenoise
- openvdb
- osmscout-server
- osrm-backend
- p3x-onenote
- pagmo2
- paraview
- pdal
- playonlinux
- plexamp
- protontricks
- prusa-slicer
- python310Packages.bpycv
- python310Packages.enamlx
- python310Packages.hepmc3
- python310Packages.pythonocc-core
- python39Packages.bpycv
- python39Packages.enamlx
- python39Packages.hepmc3
- python39Packages.pygmo
- python39Packages.pythonocc-core
- qgis
- qgis-ltr
- radicle-upstream
- rambox-pro
- raven-reader
- remnote
- root
- saleae-logic-2
- session-desktop-appimage
- smesh
- sonixd
- ssb-patchwork
- standardnotes
- station
- steam
- steam-run
- steam-tui
- steamcmd
- super-slicer (super-slicer-latest)
- sysdig
- tbb
- tiledb
- timeular
- tracy
- trezor-suite
- tusk
- uhk-agent
- uhk-udev-rules
- unity3d
- unityhub
- via
- vial
- wootility
- xfitter
- xivlauncher
- yoda-with-root
- ytmdesktop
- zettlr
- zulip
