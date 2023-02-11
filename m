From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_ttf: 2.20.1 -> 2.20.2
Date: Sat, 11 Feb 2023 20:41:27 +0000
Message-ID: <215783.c1426872580@nixpkgs.nixlore.dev>
In-Reply-To: <215783@nixpkgs.nixlore.dev>
References: <215783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215783#issuecomment-1426872580
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 215783` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- davinci-resolve
- itch
- python310Packages.rl-coach
- retrofe

  1 package blacklisted:

- appimage-run-tests

  7 packages failed to build:

- pureref => requireFile
- python311Packages.pyautogui
- python311Packages.pygame => fatal error: longintrepr.h: No such file or directory; python310Packages.pygame builds fine.
- python311Packages.pygame-gui
- python311Packages.pygetwindow
- python311Packages.pyrect
- python311Packages.pytmx

  155 packages built:

- SDL2_ttf
- Sylk
- _20kly
- alephone
- altair
- anki-bin
- anytype
- appimage-run
- beekeeper-studio
- betterdiscord-installer
- blobwars
- blockattack
- bloomrpc
- bootstrap-studio
- brutalmaze
- buttercup-desktop
- caprine-bin
- cataclysm-dda
- cataclysm-dda-git
- chrysalis
- cider
- colobot
- cozy-drive
- crypto-org-wallet
- devdocs-desktop
- electron-mail
- electronplayer
- endgame-singularity
- enigma
- fheroes2
- firefly-desktop
- flare
- flexoptix-app
- fluent-reader
- framesh
- freeciv (freeciv_gtk)
- freeciv_qt
- freeciv_sdl2
- freenukum
- frescobaldi
- frogatto
- fspy
- guile-sdl2
- haskellPackages.grid-proto
- haskellPackages.piyo
- haskellPackages.sdl2-ttf
- hedgewars
- instead
- instead-launcher
- irccloud
- joplin-desktop
- keet
- kodiPackages.steam-launcher
- lbreakouthd
- lbry
- ldtk
- ledger-live-desktop
- lens
- lincity_ng
- liquidsoap
- logseq
- losslesscut-bin
- lpairs2
- lunar-client
- lutris
- lutris-free
- mame
- mame-tools
- manaplus
- marktext
- mathpix-snipping-tool
- mendeley
- mepo
- minigalaxy
- mobilecoin-wallet
- molotov
- moonlight-qt
- motrix
- museeks
- mycrypto
- neo4j-desktop
- neverball
- notable
- notion-app-enhanced
- np2kai
- nsz (python310Packages.nsz)
- nuclear
- octant-desktop
- openmsx
- osu-lazer-bin
- p3x-onenote
- passky-desktop
- picoloop
- playonlinux
- plexamp
- polypane
- protontricks
- pysolfc
- python310Packages.kivy
- python310Packages.pyautogui
- python310Packages.pygame
- python310Packages.pygame-gui
- python310Packages.pygame_sdl2
- python310Packages.pygetwindow
- python310Packages.pyrect
- python310Packages.pysdl2
- python310Packages.pytmx
- python311Packages.kivy
- python311Packages.nsz
- python311Packages.pygame_sdl2
- python311Packages.pysdl2
- radicle-upstream
- rambox
- raven-reader
- remnote
- renpy
- saleae-logic-2
- session-desktop
- simh
- snipes
- solarus
- solarus-quest-editor
- sonixd
- ssb-patchwork
- standardnotes
- station
- steam
- steam-rom-manager
- steam-run
- steam-tui
- steamcmd
- steamos-devkit
- tauon
- the-legend-of-edgar
- timeular
- tome4
- trackballs
- trezor-suite
- tusk
- uhk-agent
- uhk-udev-rules
- ultrastardx
- unityhub
- vcmi
- via
- vial
- video2midi
- wesnoth (wesnoth-dev)
- wootility
- xivlauncher
- youtube-music
- ytmdesktop
- zecwallet-lite
- zettlr
- zulip
