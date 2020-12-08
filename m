From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pyxdg: 0.26 -> 0.27
Date: Tue, 08 Dec 2020 01:10:19 +0000
Message-ID: <101045.c740284805@nixpkgs.nixlore.dev>
In-Reply-To: <101045@nixpkgs.nixlore.dev>
References: <101045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101045#issuecomment-740284805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 101045` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- bedup
- dasher
- gammastep
- lxqt.obconf-qt
- python37Packages.bedup
- python38Packages.bedup
- redshift
- redshift-wlr
- run-scaled
- setzer
- zim

  6 packages failed to build:

- deluge (deluge-2_x)
- deluge-1_x
- khal
- linkchecker
- stig
- styx

  12 packages built:

- cligh
- curseradio
- gitAndTools.pass-git-helper
- hamster
- mimeo
- python27Packages.pyxdg
- python37Packages.bugwarrior
- python37Packages.pyxdg
- python37Packages.suseapi
- python38Packages.bugwarrior
- python38Packages.pyxdg
- python38Packages.suseapi

Going to fix those build failures in another PR.
