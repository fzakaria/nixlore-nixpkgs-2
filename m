From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-abrmd: 2.3.3 -> 2.4.0
Date: Tue, 09 Feb 2021 17:30:35 +0000
Message-ID: <112538.c776108221@nixpkgs.nixlore.dev>
In-Reply-To: <112538@nixpkgs.nixlore.dev>
References: <112538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112538#issuecomment-776108221
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112538` at a9ee1d18 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  3 packages failed to build:

- fwupd <https://gist.github.com/3114568646dc9833c4b48cbfe8cc799a>
- gnome-firmware-updater
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)

  3 packages built:

- tpm2-abrmd <https://gist.github.com/626ef4b4188d70750d8283b1d0c38b7d>
- tpm2-pkcs11 <https://gist.github.com/0549eb16adc031ba57eeb448046723f5>
- tpm2-tools <https://gist.github.com/cc5d10e6f00ac0a9182586d285fa23fb>
