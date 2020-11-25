From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: enable sixel support
Date: Wed, 25 Nov 2020 12:29:09 +0000
Message-ID: <104865.c733677815@nixpkgs.nixlore.dev>
In-Reply-To: <104865@nixpkgs.nixlore.dev>
References: <104865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104865#issuecomment-733677815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104865` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mpc-qt

  16 packages built:

- celluloid
- curseradio
- jellyfin-mpv-shim
- jftui
- minitube
- mpv
- mpv-unwrapped
- mpvScripts.mpris
- plex-media-player
- plex-mpv-shim
- python37Packages.mpv
- python38Packages.mpv
- qimgv
- somafm-cli
- sublime-music
- tuijam

mpc-qr is already broken on master. Sending a PR to fix that.
