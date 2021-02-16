From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tools: 4.1.3 -> 5.0
Date: Tue, 16 Feb 2021 01:29:30 +0000
Message-ID: <113246.c779525872@nixpkgs.nixlore.dev>
In-Reply-To: <113246@nixpkgs.nixlore.dev>
References: <113246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113246#issuecomment-779525872
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113246` at 88f8fcfe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  3 packages failed to build:

- fwupd <https://gist.github.com/d98df648ce207e6e07393c131666feb0>
- gnome-firmware-updater <https://gist.github.com/378d17215f3127d4fba71817058d61ca>
- libsForQt5.discover <https://gist.github.com/3dbd5e2a7a44a5a75d2f3fdfd7061296> (libsForQt515.discover ,plasma5Packages.discover)

  2 packages built:

- tpm2-pkcs11 <https://gist.github.com/5ecfdd1a85d22a5ddeeb8766dec0321d>
- tpm2-tools <https://gist.github.com/5e62121577c095d56c9fd38920531e3f>
