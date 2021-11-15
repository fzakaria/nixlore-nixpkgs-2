From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: 590 -> 596
Date: Mon, 15 Nov 2021 13:33:05 +0000
Message-ID: <146034.c968914915@nixpkgs.nixlore.dev>
In-Reply-To: <146034@nixpkgs.nixlore.dev>
References: <146034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146034#issuecomment-968914915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 146034` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

71 packages marked as broken and skipped:

- libsForQt512.akonadi
- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-calendar-tools
- libsForQt512.akonadi-contacts
- libsForQt512.akonadi-import-wizard
- libsForQt512.akonadi-mime
- libsForQt512.akonadi-notes
- libsForQt512.akonadi-search
- libsForQt512.akonadiconsole
- libsForQt512.akregator
- libsForQt512.calendarsupport
- libsForQt512.eventviews
- libsForQt512.incidenceeditor
- libsForQt512.kaddressbook
- libsForQt512.kalarm
- libsForQt512.kalarmcal
- libsForQt512.kdepim-addons
- libsForQt512.kdepim-runtime
- libsForQt512.kgpg
- libsForQt512.kmail
- libsForQt512.kmail-account-wizard
- libsForQt512.kmailtransport
- libsForQt512.knotes
- libsForQt512.kontact
- libsForQt512.korganizer
- libsForQt512.libgravatar
- libsForQt512.libkdepim
- libsForQt512.libksieve
- libsForQt512.mailcommon
- libsForQt512.mailimporter
- libsForQt512.mbox-importer
- libsForQt512.pim-data-exporter
- libsForQt512.pim-sieve-editor
- libsForQt512.pimcommon
- libsForQt514.akonadi
- libsForQt514.akonadi-calendar
- libsForQt514.akonadi-calendar-tools
- libsForQt514.akonadi-contacts
- libsForQt514.akonadi-import-wizard
- libsForQt514.akonadi-mime
- libsForQt514.akonadi-notes
- libsForQt514.akonadi-search
- libsForQt514.akonadiconsole
- libsForQt514.akregator
- libsForQt514.calendarsupport
- libsForQt514.eventviews
- libsForQt514.incidenceeditor
- libsForQt514.kaddressbook
- libsForQt514.kalarm
- libsForQt514.kalarmcal
- libsForQt514.kdepim-addons
- libsForQt514.kdepim-runtime
- libsForQt514.kgpg
- libsForQt514.kmail
- libsForQt514.kmail-account-wizard
- libsForQt514.kmailtransport
- libsForQt514.knotes
- libsForQt514.kontact
- libsForQt514.korganizer
- libsForQt514.libgravatar
- libsForQt514.libkdepim
- libsForQt514.libksieve
- libsForQt514.mailcommon
- libsForQt514.mailimporter
- libsForQt514.mbox-importer
- libsForQt514.pim-data-exporter
- libsForQt514.pim-sieve-editor
- libsForQt514.pimcommon
- ovftool
- timedoctor
- unixODBCDrivers.mysql

3 packages blacklisted:

- appimage-run-tests
- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  1 package failed to build and already failed to build on hydra master:

- snabb: log was empty

  9 packages failed to build and are new build failures:

- android-studio: log was empty
- (androidStudioPackages.stable): log was empty
- ciscoPacketTracer7: log was empty
- ciscoPacketTracer8: log was empty
- flexoptix-app: log was empty
- houdini: log was empty
- quartus-prime-lite: log was empty
- runescape: log was empty
- vmware-horizon-client: log was empty

185 packages built:

- R
- Sylk
- altair
- androidStudioPackages.beta
- androidStudioPackages.canary
- androidStudioPackages.dev
- anki-bin
- anytype
- appimage-run
- apple-music-electron
- arduino-ci
- arduino-cli
- automysqlbackup
- awscli
- awscli2
- bash-my-aws
- bat
- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batwatch
- bat-extras.prettybat
- beekeeper-studio
- betterdiscord-installer
- bitscope.chart
- bitscope.console
- bitscope.display
- bitscope.dso
- bitscope.logic
- bitscope.meter
- bitscope.proto
- bitscope.server
- bottles
- bsdgames
- buttercup-desktop
- calligra
- chrysalis
- clonehero
- conda
- conky
- cozy-drive
- crypto-org-wallet
- devdocs-desktop
- diesel-cli
- diffoscope
- dropbox
- dropbox-cli
- electron-mail
- electronplayer
- esphome
- fahclient
- flutter (flutterPackages.stable)
- git-recent
- git-remote-codecommit
- gitRepo
- haskellPackages.neuron
- herwig
- home-manager
- hover
- iceshelf
- irccloud
- joplin-desktop
- keeweb
- kmymoney
- kodiPackages.steam-launcher
- lbry
- ledger-live-desktop
- left4gore-bin
- lens
- less
- libsForQt5.akonadi (libsForQt515.akonadi ,plasma5Packages.akonadi)
- libsForQt5.akonadi-calendar (libsForQt515.akonadi-calendar ,plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-calendar-tools (libsForQt515.akonadi-calendar-tools ,plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-contacts (libsForQt515.akonadi-contacts ,plasma5Packages.akonadi-contacts)
- libsForQt5.akonadi-import-wizard (libsForQt515.akonadi-import-wizard ,plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadi-mime (libsForQt515.akonadi-mime ,plasma5Packages.akonadi-mime)
- libsForQt5.akonadi-notes (libsForQt515.akonadi-notes ,plasma5Packages.akonadi-notes)
- libsForQt5.akonadi-search (libsForQt515.akonadi-search ,plasma5Packages.akonadi-search)
- libsForQt5.akonadiconsole (libsForQt515.akonadiconsole ,plasma5Packages.akonadiconsole)
- libsForQt5.akregator (libsForQt515.akregator ,plasma5Packages.akregator)
- libsForQt5.calendarsupport (libsForQt515.calendarsupport ,plasma5Packages.calendarsupport)
- libsForQt5.eventviews (libsForQt515.eventviews ,plasma5Packages.eventviews)
- libsForQt5.incidenceeditor (libsForQt515.incidenceeditor ,plasma5Packages.incidenceeditor)
- libsForQt5.kaddressbook (libsForQt515.kaddressbook ,plasma5Packages.kaddressbook)
- libsForQt5.kalarm (libsForQt515.kalarm ,plasma5Packages.kalarm)
- libsForQt5.kalarmcal (libsForQt515.kalarmcal ,plasma5Packages.kalarmcal)
- libsForQt5.kdepim-addons (libsForQt515.kdepim-addons ,plasma5Packages.kdepim-addons)
- libsForQt5.kdepim-runtime (libsForQt515.kdepim-runtime ,plasma5Packages.kdepim-runtime)
- libsForQt5.kgpg (libsForQt515.kgpg ,plasma5Packages.kgpg)
- libsForQt5.kmail (libsForQt515.kmail ,plasma5Packages.kmail)
- libsForQt5.kmail-account-wizard (libsForQt515.kmail-account-wizard ,plasma5Packages.kmail-account-wizard)
- libsForQt5.kmailtransport (libsForQt515.kmailtransport ,plasma5Packages.kmailtransport)
- libsForQt5.knotes (libsForQt515.knotes ,plasma5Packages.knotes)
- libsForQt5.kontact (libsForQt515.kontact ,plasma5Packages.kontact)
- libsForQt5.korganizer (libsForQt515.korganizer ,plasma5Packages.korganizer)
- libsForQt5.libgravatar (libsForQt515.libgravatar ,plasma5Packages.libgravatar)
- libsForQt5.libkdepim (libsForQt515.libkdepim ,plasma5Packages.libkdepim)
- libsForQt5.libksieve (libsForQt515.libksieve ,plasma5Packages.libksieve)
- libsForQt5.mailcommon (libsForQt515.mailcommon ,plasma5Packages.mailcommon)
- libsForQt5.mailimporter (libsForQt515.mailimporter ,plasma5Packages.mailimporter)
- libsForQt5.mbox-importer (libsForQt515.mbox-importer ,plasma5Packages.mbox-importer)
- libsForQt5.pim-data-exporter (libsForQt515.pim-data-exporter ,plasma5Packages.pim-data-exporter)
- libsForQt5.pim-sieve-editor (libsForQt515.pim-sieve-editor ,plasma5Packages.pim-sieve-editor)
- libsForQt5.pimcommon (libsForQt515.pimcommon ,plasma5Packages.pimcommon)
- lightworks
- losslesscut-bin
- lunar-client
- lutris
- lutris-free
- mariadb
- marktext
- mate.caja-dropbox
- mathpix-snipping-tool
- molotov
- monotone
- mycrypto
- neo4j-desktop
- nethack
- nethack-qt
- nethack-x11
- neuron-notes
- nimbo
- notable
- nuclear
- octant-desktop
- p3x-onenote
- platformio
- playonlinux
- plex
- plexamp
- postgresql11Packages.plr
- postgresql12Packages.plr
- postgresqlPackages.plr (postgresql13Packages.plr)
- postgresql14Packages.plr
- powershell
- protontricks
- python38Packages.cnvkit
- python38Packages.rivet
- python38Packages.rpy2
- python38Packages.ydiff
- python39Packages.cnvkit
- rivet (python39Packages.rivet)
- python39Packages.rpy2
- ydiff (python39Packages.ydiff)
- radicle-upstream
- rambox-pro
- ranger
- rstudio
- rstudioWrapper
- saleae-logic-2
- session-desktop-appimage
- sherpa
- shticker-book-unwritten
- sidequest
- sogo
- sope
- spark (spark3)
- spark2
- ssb-patchwork
- ssm-session-manager-plugin
- standardnotes
- station
- steam
- steam-run
- steam-run-native
- steam-tui
- steamcmd
- tests.trivial-builders.references
- thepeg
- timeular
- trezor-suite
- trojita
- tusk
- unison-ucm
- unityhub
- unvanquished
- via
- vial
- vscode-fhs
- vscodium-fhs
- wootility
- ytmdesktop
- zanshin
- zettlr
- zulip

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

sidequest:

Using CC=cc, CXX=c++, AR=ar or LD=cc prevents cross compiling.
Please use ``CC=${stdenv.cc.targetPrefix}cc``, ``CXX=${stdenv.cc.targetPrefix}c++``, ``AR=${stdenv.cc.targetPrefix}ar`` or ``LD=${stdenv.cc.targetPrefix}cc``.
