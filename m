From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: enable sixel support
Date: Wed, 25 Nov 2020 16:47:14 +0000
Message-ID: <104865.c733823275@nixpkgs.nixlore.dev>
In-Reply-To: <104865@nixpkgs.nixlore.dev>
References: <104865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104865#issuecomment-733823275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104865` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- jellyfin-mpv-shim
- sublime-music

  1 package failed to build:

- mpc-qt

  7 packages built:

- curseradio
- mpv-unwrapped
- plex-mpv-shim
- python37Packages.mpv
- python38Packages.mpv
- somafm-cli
- tuijam

mpc-qt failure is mac related and does not block this PR.
