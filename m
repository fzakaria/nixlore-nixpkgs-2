From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhs-userenv-bubblewrap: symlink share directory when there's no need to merge
Date: Mon, 11 Apr 2022 08:16:46 +0000
Message-ID: <164825.c1094691518@nixpkgs.nixlore.dev>
In-Reply-To: <164825@nixpkgs.nixlore.dev>
References: <164825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164825#issuecomment-1094691518
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 164825` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- timedoctor

  2 packages failed to build:

- ciscoPacketTracer7
- ciscoPacketTracer8

  74 packages built:

- Sylk
- altair
- android-studio (androidStudioPackages.stable)
- androidStudioPackages.beta
- androidStudioPackages.canary
- androidStudioPackages.dev
- anki-bin
- anytype
- apple-music-electron
- beekeeper-studio
- betterdiscord-installer
- bloomrpc
- bottles
- buttercup-desktop
- chrysalis
- cozy-drive
- crypto-org-wallet
- devdocs-desktop
- electron-mail
- electronplayer
- firefly-desktop
- flexoptix-app
- fspy
- heroic
- irccloud
- itch
- itch-setup
- joplin-desktop
- keeweb
- kodiPackages.steam-launcher
- lbry
- ledger-live-desktop
- lens
- losslesscut-bin
- lunar-client
- lutris
- lutris-free
- marktext
- mathpix-snipping-tool
- minigalaxy
- mobilecoin-wallet
- molotov
- mycrypto
- neo4j-desktop
- notable
- notion-app-enhanced
- nuclear
- octant-desktop
- p3x-onenote
- playonlinux
- plexamp
- protontricks
- radicle-upstream
- rambox-pro
- saleae-logic-2
- session-desktop-appimage
- ssb-patchwork
- standardnotes
- station
- steam
- steam-run
- steam-tui
- steamcmd
- timeular
- trezor-suite
- tusk
- unityhub
- via
- vial
- vscode-fhs
- vscodium-fhs
- wootility
- ytmdesktop
- zettlr

Failures were due to requireFile
