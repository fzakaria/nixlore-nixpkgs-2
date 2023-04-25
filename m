From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] plasma5Packages: restrict platforms
Date: Tue, 25 Apr 2023 06:44:14 +0000
Message-ID: <228016.c1521235622@nixpkgs.nixlore.dev>
In-Reply-To: <228016@nixpkgs.nixlore.dev>
References: <228016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228016#issuecomment-1521235622
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 228016` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  19 packages marked as broken and skipped:

- ajour
- dfilemanager
- kaffeine
- krunner-pass
- krunner-translator
- latte-dock
- libsForQt5.alkimia
- libsForQt5.falkon
- libsForQt5.tokodon
- lightly-qt
- ludusavi
- maia-icon-theme
- plasma-pass
- plasma5Packages.alkimia
- plasma5Packages.falkon
- plasma5Packages.tokodon
- quassel
- quasselClient
- virt-manager-qt

  2 packages failed to build:

- libsForQt5.phonon (plasma5Packages.phonon)
- libsForQt5.phonon.dev (plasma5Packages.phonon.dev)
