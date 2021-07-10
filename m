From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhs-user-env-bubblewrap: add compatibility for pipewire alsa emulation
Date: Sat, 10 Jul 2021 12:00:12 +0000
Message-ID: <129846.c877626583@nixpkgs.nixlore.dev>
In-Reply-To: <129846@nixpkgs.nixlore.dev>
References: <129846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129846#issuecomment-877626583
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- flexoptix-app
- minetime

  61 packages built:

- Sylk
- altair
- android-studio
- androidStudioPackages.beta
- androidStudioPackages.canary
- androidStudioPackages.dev
- anki-bin
- apple-music-electron
- betterdiscord-installer
- bottles
- chrysalis
- crypto-org-wallet
- deltachat-electron
- devdocs-desktop
- electron-mail
- electronplayer
- irccloud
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
- molotov
- mycrypto
- neo4j-desktop
- notable
- nuclear
- octant-desktop
- p3x-onenote
- playonlinux
- plexamp
- protontricks
- radicle-upstream
- rambox-pro
- ssb-patchwork
- standardnotes
- station
- steam
- steam-run
- steam-run-native
- steam-tui
- steamcmd
- timedoctor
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

The failing packages are unrelated to this change (sources return 404).
