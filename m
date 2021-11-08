From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygame: 2.0.1 -> 2.1.0
Date: Mon, 08 Nov 2021 15:13:27 +0000
Message-ID: <136009.c963257046@nixpkgs.nixlore.dev>
In-Reply-To: <136009@nixpkgs.nixlore.dev>
References: <136009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136009#issuecomment-963257046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 136009` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- impressive
- libsForQt512.soundkonverter
- libsForQt514.soundkonverter
- python38Packages.rl-coach
- python39Packages.rl-coach

1 package blacklisted:

- appimage-run-tests

  1 package failed to build and already failed to build on hydra master:

- worldofgoo: log was empty

  15 packages failed to build and are new build failures:

- anytype: log was empty
- endgame-singularity: log was empty
- flexoptix-app: log was empty
- frogatto: log was empty
- gnome.aisleriot: log was empty
- hedgewars: log was empty
- notable: log was empty
- nxengine-evo: log was empty
- plexamp: log was empty
- pysolfc: log was empty
- rambox-pro: log was empty
- rocksndiamonds: log was empty
- saleae-logic-2: log was empty
- trezor-suite: log was empty
- via: log was empty

118 packages built:

- MMA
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
- brutalmaze
- buttercup-desktop
- cantoolz
- cataclysm-dda
- cataclysm-dda-git
- cdogs-sdl
- chocolateDoom
- chromium-bsu
- chrysalis
- commandergenius
- cozy-drive
- craftos-pc
- crawlTiles
- crispyDoom
- crypto-org-wallet
- devdocs-desktop
- easyrpg-player
- eduke32
- electron-mail
- electronplayer
- enigma
- fheroes2
- flare
- frescobaldi
- gemrb
- guile-sdl2
- haskellPackages.Raincat
- haskellPackages.piyo
- haskellPackages.sdl2-mixer
- instead
- instead-launcher
- irccloud
- ivan
- joplin-desktop
- julius
- jumpnbump
- keeweb
- lbry
- ledger-live-desktop
- lens
- liberal-crime-squad
- soundkonverter (libsForQt5.soundkonverter)
- lightspark
- linuxband
- losslesscut-bin
- lunar-client
- manaplus
- mar1d
- marktext
- mathpix-snipping-tool
- methane
- midisheetmusic
- moc
- molotov
- mycrypto
- neo4j-desktop
- np2kai
- nuclear
- octant-desktop
- opendune
- p3x-onenote
- pingus
- playonlinux
- python38Packages.kivy
- python38Packages.mido
- python38Packages.pygame
- python38Packages.pygame-gui
- python38Packages.pygame_sdl2
- python38Packages.pysdl2
- python38Packages.pytmx
- python39Packages.kivy
- python39Packages.mido
- python39Packages.pygame
- python39Packages.pygame-gui
- python39Packages.pygame_sdl2
- python39Packages.pysdl2
- python39Packages.pytmx
- radicle-upstream
- renpy
- retrofe
- ryujinx
- session-desktop-appimage
- sfrotz
- solfege
- ssb-patchwork
- standardnotes
- station
- steam-run-native
- steam-tui
- taisei
- tauon
- timeular
- timidity
- trackballs
- tusk
- ultrastardx
- unityhub
- vial
- video2midi
- wesnoth (wesnoth-dev)
- wootility
- ytmdesktop
- zettlr
- zulip

---

build failures are on my side but since most packages build successful I assume the update  works for the others, too.
