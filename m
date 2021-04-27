From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tools: fix broken wrappers
Date: Tue, 27 Apr 2021 18:11:51 +0000
Message-ID: <120905.c827809701@nixpkgs.nixlore.dev>
In-Reply-To: <120905@nixpkgs.nixlore.dev>
References: <120905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120905#issuecomment-827809701
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120905` at d7564b07 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  5 packages built successfully:

- fwupd
- gnome-firmware-updater
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- tpm2-pkcs11
- tpm2-tools

--------

Result of `nixpkgs-review pr 120905` at d7564b07 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  6 packages built successfully:

- fwupd
- gnome-firmware-updater
- gnome3.gnome-software
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- tpm2-pkcs11
- tpm2-tools
