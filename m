From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mujs: fix darwin dylib
Date: Mon, 11 Sep 2023 14:57:12 +0000
Message-ID: <254467.c1714059738@nixpkgs.nixlore.dev>
In-Reply-To: <254467@nixpkgs.nixlore.dev>
References: <254467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254467#issuecomment-1714059738
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 254467` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- anki
- anki.dist
- anki.doc
- anki.man
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- libsForQt5.tokodon
- mnemosyne
- mnemosyne.dist
- mpc-qt
- plasma5Packages.tokodon
- sublime-music
- sublime-music.dist
- wtwitch

  1 package failed to build:

- tomato-c

  22 packages built:

- ani-cli
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dmlive
- dra-cla
- hydrus
- hydrus.doc
- klipperscreen
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.man
- mujs
- python310Packages.mpv
- python310Packages.mpv.dist
- python311Packages.mpv
- python311Packages.mpv.dist
- sioyek
- somafm-cli
- subtitleedit
- ytfzf
