From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_mixer: add "dev" output
Date: Tue, 20 Sep 2022 09:43:07 +0000
Message-ID: <191779.c1252103224@nixpkgs.nixlore.dev>
In-Reply-To: <191779@nixpkgs.nixlore.dev>
References: <191779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191779#issuecomment-1252103224
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 191779` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- itch
- python310Packages.rl-coach
- python39Packages.rl-coach

  1 package blacklisted:

- appimage-run-tests

  31 packages failed to build:

- anytype
- bottles
- buttercup-desktop
- cataclysm-dda-git
- electron-mail
- firefly-desktop
- flexoptix-app
- frescobaldi
- keeweb
- lutris
- marktext
- minigalaxy
- mobilecoin-wallet
- neo4j-desktop
- playonlinux
- python310Packages.kivy
- python310Packages.pyautogui
- python310Packages.pysdl2 logs <https://termbin.com/fadi>
- python310Packages.pytmx
- python39Packages.kivy
- python39Packages.pyautogui
- python39Packages.pysdl2
- python39Packages.pytmx
- standardnotes
- tauon
- timeular
- trezor-suite
- unityhub
- worldofgoo
- xivlauncher
- zettlr

  146 packages built:

- SDL2_mixer
- Sylk
- _1oom
- _20kly
- abbaye-des-morts
- altair
- anki-bin
- appimage-run
- apple-music-electron
- augustus
- beekeeper-studio
- betterdiscord-installer
- blobwars
- blockattack
- bloomrpc
- bootstrap-studio
- brutalmaze
- caprine-bin
- cataclysm-dda
- cdogs-sdl
- chocolateDoom
- chromium-bsu
- chrysalis
- cider
- commandergenius
- cozy-drive
- craftos-pc
- crawlTiles
- crispyDoom
- crypto-org-wallet
- davinci-resolve
- devdocs-desktop
- eduke32
- electronplayer
- endgame-singularity
- enigma
- eternity
- fheroes2
- flare
- framesh
- freeciv (freeciv_gtk)
- freeciv_qt
- freeciv_sdl2
- frogatto
- fspy
- gemrb
- guile-sdl2
- haskellPackages.Raincat
- haskellPackages.grid-proto
- haskellPackages.piyo
- haskellPackages.sdl2-mixer
- hedgewars
- heroic
- infra-arcana
- instead
- instead-launcher
- irccloud
- ivan
- joplin-desktop
- julius
- jumpnbump
- kodiPackages.steam-launcher
- lbreakouthd
- lbry
- ldtk
- ledger-live-desktop
- lens
- liberal-crime-squad
- lightspark
- lincity_ng
- losslesscut-bin
- lpairs2
- lunar-client
- lzwolf
- manaplus
- mar1d
- mathpix-snipping-tool
- methane
- molotov
- mycrypto
- notable
- notion-app-enhanced
- np2kai
- nuclear
- nxengine-evo
- octant-desktop
- opendune
- opensupaplex
- p3x-onenote
- passky-desktop
- pingus
- plexamp
- prboom-plus
- protontricks
- pysolfc
- python310Packages.pygame
- python310Packages.pygame-gui
- python310Packages.pygame_sdl2 (logs) <https://termbin.com/2llb>
- python310Packages.pygetwindow
- python310Packages.pyrect
- python39Packages.pygame
- python39Packages.pygame-gui
- python39Packages.pygame_sdl2
- python39Packages.pygetwindow
- python39Packages.pyrect
- radicle-upstream
- rambox-pro
- raven-reader
- remnote
- renpy
- retrofe
- rocksndiamonds
- ryujinx
- saleae-logic-2
- session-desktop
- sfrotz
- sonixd
- space-cadet-pinball
- srb2
- srb2kart
- ssb-patchwork
- station
- steam
- steam-rom-manager
- steam-run
- steam-tui
- steamcmd
- taisei
- the-legend-of-edgar
- toppler
- trackballs
- tusk
- uhk-agent
- uhk-udev-rules
- ultrastardx
- vcmi
- vengi-tools
- via
- vial
- video2midi
- wargus
- wesnoth (wesnoth-dev)
- wootility
- ytmdesktop
- zecwallet-lite
- zulip

**Failed packages logs at: [pr-191779-logs.tar.gz](https://github.com/NixOS/nixpkgs/files/9607762/pr-191779-logs.tar.gz)**

On log absence likely a package dependency is broken.
