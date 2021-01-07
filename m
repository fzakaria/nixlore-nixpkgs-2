From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslang: 8.13.3743 -> 11.1.0
Date: Thu, 07 Jan 2021 08:14:50 +0000
Message-ID: <108526.c755959539@nixpkgs.nixlore.dev>
In-Reply-To: <108526@nixpkgs.nixlore.dev>
References: <108526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108526#issuecomment-755959539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108526` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages failed to build and are new build failures:

- celluloid: log was empty
- curseradio: log was empty
- jellyfin-mpv-shim: log was empty
- jftui: log was empty
- libplacebo
- minitube
- mpc-qt
- mpv</a>
- mpv-unwrapped
- mpvScripts.mpris
- plex-media-player
- plex-mpv-shim
- python37Packages.mpv
- python38Packages.mpv
- python39Packages.mpv
- qimgv
- somafm-cli
- sublime-music
- tuijam

9 packages built:

- corectrl
- glslang
- lutris
- lutris-free
- lutris-unwrapped
- qmplay2
- vulkan-tools
- vulkan-tools-lunarg
- vulkan-validation-layers

mpv fails to build
