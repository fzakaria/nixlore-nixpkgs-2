From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xlib: 0.28 -> 0.29
Date: Thu, 07 Jan 2021 10:21:56 +0000
Message-ID: <108619.c756026185@nixpkgs.nixlore.dev>
In-Reply-To: <108619@nixpkgs.nixlore.dev>
References: <108619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108619#issuecomment-756026185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108619` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

6 packages marked as broken and skipped:

- jellyfin-mpv-shim
- python37Packages.py3status
- python38Packages.py3status
- python39Packages.py3status
- remarkable-mouse
- safeeyes

  12 packages failed to build and are *not* new build failures:

- i3-balance-workspace: log was empty
- plover.dev: log https://hastebin.com/raw/wumedodomi <https://hastebin.com/raw/wumedodomi>
- plover.stable: log https://hastebin.com/raw/enikayacag <https://hastebin.com/raw/enikayacag>
- powerline: log https://hastebin.com/raw/enikayacag <https://hastebin.com/raw/enikayacag>
- (python38Packages.powerline): log https://hastebin.com/raw/enikayacag <https://hastebin.com/raw/enikayacag>
- python37Packages.i3ipc: log https://hastebin.com/raw/enikayacag <https://hastebin.com/raw/enikayacag>
- python37Packages.powerline: log https://hastebin.com/raw/enikayacag <https://hastebin.com/raw/enikayacag>
- python37Packages.pynput: log https://hastebin.com/raw/liyetobira <https://hastebin.com/raw/liyetobira>
- python38Packages.i3ipc: log https://hastebin.com/raw/liyetobira <https://hastebin.com/raw/liyetobira>
- python38Packages.pynput: log https://hastebin.com/raw/vuzimiquvu <https://hastebin.com/raw/vuzimiquvu>
- python39Packages.i3ipc: log https://hastebin.com/raw/vuzimiquvu <https://hastebin.com/raw/vuzimiquvu>
- python39Packages.powerline: log https://hastebin.com/raw/vuzimiquvu <https://hastebin.com/raw/vuzimiquvu>

10 packages built:

- neap
- python37Packages.ewmh
- python37Packages.ueberzug
- python37Packages.xlib
- python38Packages.ewmh
- ueberzug (python38Packages.ueberzug)
- python38Packages.xlib
- python39Packages.ewmh
- python39Packages.ueberzug
- python39Packages.xlib
