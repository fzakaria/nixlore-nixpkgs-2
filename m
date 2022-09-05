From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_image: 2.0.5 -> 2.6.2
Date: Mon, 05 Sep 2022 22:35:23 +0000
Message-ID: <187685.c1237506691@nixpkgs.nixlore.dev>
In-Reply-To: <187685@nixpkgs.nixlore.dev>
References: <187685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187685#issuecomment-1237506691
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 187685` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- anbox
- aqemu
- itch
- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxKernel.packages.linux_5_4_hardened.virtualbox
- linuxKernel.packages.linux_testing_bcachefs.virtualbox
- linuxPackages_5_4_hardened.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- python310Packages.rl-coach
- python39Packages.rl-coach
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- session-desktop-appimage

  1 package blacklisted:

- appimage-run-tests

  21 packages failed to build:

- _20kly
- brutalmaze
- endgame-singularity
- frescobaldi
- keeperrl
- koboredux
- pysolfc
- python310Packages.pyautogui
- python310Packages.pygame
- python310Packages.pygame-gui
- python310Packages.pygetwindow
- python310Packages.pyrect
- python310Packages.pytmx
- python39Packages.pyautogui
- python39Packages.pygame
- python39Packages.pygame-gui
- python39Packages.pygetwindow
- python39Packages.pyrect
- python39Packages.pytmx
- toppler
- video2midi

  201 packages built:

- SDL2_image
- Sylk
- abbaye-des-morts
- alephone
- alpine-make-vm-image
- altair
- anki-bin
- anytype
- appimage-run
- apple-music-electron
- assaultcube
- beekeeper-studio
- betterdiscord-installer
- blobby
- blobwars
- blockattack
- bloomrpc
- bootstrap-studio
- bottles
- buttercup-desktop
- caprine-bin
- cataclysm-dda
- cataclysm-dda-git
- cdogs-sdl
- chromium-bsu
- chrysalis
- cider
- cloud-init
- cloud-utils
- colima
- colobot
- commandergenius
- cot (python310Packages.cot)
- cozy-drive
- crawlTiles
- crypto-org-wallet
- davinci-resolve
- devdocs-desktop
- devilutionx
- diffoscope
- electron-mail
- electronplayer
- enigma
- fheroes2
- firefly-desktop
- flare
- flexoptix-app
- framesh
- freeciv (freeciv_gtk)
- freeciv_qt
- freeciv_sdl2
- frogatto
- fspy
- gnome.gnome-boxes
- gource
- guile-sdl2
- haskellPackages.Raincat
- haskellPackages.piyo
- haskellPackages.sdl2-image
- haskellPackages.sdl2-sprite
- heroic
- infra-arcana
- instead
- instead-launcher
- irccloud
- joplin-desktop
- keeweb
- klystrack
- koboredux-free
- kodiPackages.steam-launcher
- lbreakouthd
- lbry
- ldtk
- ledger-live-desktop
- lens
- libguestfs
- libresprite
- lima
- lincity_ng
- linthesia
- linuxKernel.packages.linux_4_14.virtualbox
- linuxPackages_4_14_hardened.virtualbox (linuxKernel.packages.linux_4_14_hardened.virtualbox)
- linuxKernel.packages.linux_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox (linuxKernel.packages.linux_4_19_hardened.virtualbox)
- linuxKernel.packages.linux_4_9.virtualbox
- linuxKernel.packages.linux_5_10.virtualbox
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_5_15.virtualbox)
- linuxPackages_hardened.virtualbox (linuxPackages_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_18.virtualbox
- linuxPackages_5_18_hardened.virtualbox (linuxKernel.packages.linux_5_18_hardened.virtualbox)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_5_19.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox)
- linuxPackages_xanmod_tt.virtualbox (linuxKernel.packages.linux_xanmod_tt.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- liquidsoap
- logstalgia
- losslesscut-bin
- lpairs2
- lunar-client
- lutris
- manaplus
- marktext
- mathpix-snipping-tool
- mepo
- mepo-x11
- methane
- minigalaxy
- mobilecoin-wallet
- molotov
- mycrypto
- neo4j-desktop
- notable
- notion-app-enhanced
- nuclear
- octant-desktop
- open-watcom-bin
- open-watcom-bin-unwrapped
- opendune
- openmsx
- openspades
- out-of-tree
- p3x-onenote
- picoloop
- pingus
- pioneer
- playonlinux
- plexamp
- prboom-plus
- protontricks
- python310Packages.guestfs
- python310Packages.kivy
- python310Packages.pygame_sdl2
- python310Packages.pysdl2
- python39Packages.cot
- python39Packages.guestfs
- python39Packages.kivy
- python39Packages.pygame_sdl2
- python39Packages.pysdl2
- qemu
- qemu-utils
- qemu_full
- qemu_kvm
- qtemu
- quickemu
- radicle-upstream
- rambox-pro
- raven-reader
- remnote
- renpy
- retrofe
- rocksndiamonds
- saleae-logic-2
- sdlpop
- solarus
- solarus-quest-editor
- solo5
- sonixd
- ssb-patchwork
- standardnotes
- station
- steam
- steam-rom-manager
- steam-run
- steam-tui
- steamcmd
- superTux
- tauon
- the-legend-of-edgar
- timeular
- tome4
- trackballs
- trezor-suite
- trigger
- tusk
- uhk-agent
- uhk-udev-rules
- ultrastardx
- unityhub
- vagrant
- vdrift-bin
- via
- vial
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
- wargus
- wesnoth (wesnoth-dev)
- wootility
- xivlauncher
- ytmdesktop
- zecwallet-lite
- zettlr
- zpool-auto-expand-partitions
- zulip
