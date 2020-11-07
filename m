From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.782 -> 0.790
Date: Sat, 07 Nov 2020 19:14:25 +0000
Message-ID: <103086.r525674696@nixpkgs.nixlore.dev>
In-Reply-To: <103086@nixpkgs.nixlore.dev>
References: <103086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103086#pullrequestreview-525674696
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 103086 [1](https://github.com/Mic92/nixpkgs-review)  2 packages marked as broken and skipped:

- bareos
- pepper    1 package blacklisted:

- tests.nixos-functions.nixosTest-test    52 packages built:

- ceph (ceph-dev)
- ceph-client
- errbot
- fava
- flexget
- hydra-check (python38Packages.hydra-check)
- libceph
- mnemosyne
- mypy (python38Packages.mypy)
- nix-pin
- python37Packages.WSME
- python37Packages.algebraic-data-types
- python37Packages.cheroot
- python37Packages.cherrypy
- python37Packages.hydra-check
- python37Packages.ics
- python37Packages.irc
- python37Packages.jaraco_logging
- python37Packages.mypy
- python37Packages.portend
- python37Packages.pyalgotrade
- python37Packages.pyls-mypy
- python37Packages.pynamodb
- python37Packages.pytest-mypy
- python37Packages.tatsu
- python37Packages.tempora
- python37Packages.typer
- python37Packages.ws4py
- python37Packages.zerobin
- python38Packages.WSME
- python38Packages.algebraic-data-types
- python38Packages.cheroot
- python38Packages.cherrypy
- python38Packages.ics
- python38Packages.irc
- python38Packages.jaraco_logging
- python38Packages.portend
- python38Packages.pyalgotrade
- python38Packages.pyls-mypy
- python38Packages.pynamodb
- python38Packages.pytest-mypy
- python38Packages.tatsu
- python38Packages.tempora
- python38Packages.typer
- python38Packages.ws4py
- python38Packages.zerobin
- sabnzbd
- sambaFull (samba4Full)
- thonny
- tribler
- ulauncher
- zfs-replicate

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
