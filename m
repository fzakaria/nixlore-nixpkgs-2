From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] atom*: drop
Date: Tue, 03 Oct 2023 14:50:13 +0000
Message-ID: <258440.c1745140653@nixpkgs.nixlore.dev>
In-Reply-To: <258440@nixpkgs.nixlore.dev>
References: <258440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258440#issuecomment-1745140653
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely only me and a handful of others are affected by this. LGTM

Result of `nixpkgs-review pr 258440` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  34 packages marked as broken and skipped:

- binance
- clockify
- electron_10
- electron_10-bin
- electron_11
- electron_11-bin
- electron_12
- electron_12-bin
- electron_13
- electron_13-bin
- electron_14
- electron_14-bin
- electron_15
- electron_15-bin
- electron_16
- electron_16-bin
- electron_17
- electron_17-bin
- electron_18
- electron_18-bin
- electron_19
- electron_19-bin
- electron_20
- electron_20-bin
- electron_21
- electron_21-bin
- electron_23
- electron_23-bin
- etcher
- hyper-haskell
- itch
- obinskit
- teleprompter
- whalebird

  37 packages built:

- azuredatastudio
- bitwarden
- breitbandmessung
- deltachat-desktop
- electron-bin (electron_26-bin)
- electron-fiddle
- electron_22 (electron_22-bin)
- electron_24 (electron_24-bin)
- electron_25-bin
- feishin
- freetube
- hakuneko
- heroic
- heroic-unwrapped
- kuro
- logseq
- mattermost-desktop
- morgen
- obsidian
- pocket-casts
- pulsar
- schildichat-desktop
- schildichat-desktop-wayland
- sidequest
- simplenote
- teams-for-linux
- termius
- todoist-electron
- trilium-desktop
- vscode
- vscode-fhs
- vscode-langservers-extracted
- vscode-with-extensions
- vscodium
- vscodium-fhs
- webtorrent_desktop
- wire-desktop
