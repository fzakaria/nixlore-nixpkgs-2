From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2020.11.24 -> 2020.11.26
Date: Thu, 26 Nov 2020 01:07:46 +0000
Message-ID: <104931.c734016193@nixpkgs.nixlore.dev>
In-Reply-To: <104931@nixpkgs.nixlore.dev>
References: <104931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104931#issuecomment-734016193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104931` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- haskellPackages.cut-the-crap
- jellyfin-mpv-shim
- kodi-cli
- persepolis
- sublime-music

  4 packages failed to build:

- mopidy-youtube
- mpc-qt
- python37Packages.tubeup
- python38Packages.tubeup

  19 packages built:

- catt
- curseradio
- mkchromecast
- mps-youtube
- plex-mpv-shim
- python27Packages.pafy
- python27Packages.youtube-dl
- python27Packages.youtube-dl-light
- python37Packages.mpv
- python37Packages.pafy
- python37Packages.youtube-dl
- python37Packages.youtube-dl-light
- python38Packages.mpv
- python38Packages.pafy
- youtube-dl (python38Packages.youtube-dl)
- youtube-dl-light (python38Packages.youtube-dl-light)
- somafm-cli
- tuijam
- ytcc

Broken packages are either already fixed or require youtube-dlc
