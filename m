From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.webtest: 2.0.32 -> 2.0.35
Date: Wed, 18 Aug 2021 22:18:15 +0000
Message-ID: <134662.c901466449@nixpkgs.nixlore.dev>
In-Reply-To: <134662@nixpkgs.nixlore.dev>
References: <134662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134662#issuecomment-901466449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 134662` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- bareos

  2 packages failed to build and already failed to build on hydra master:

- devpi-client: log was empty
- devpi-server: log was empty

  6 packages failed to build and are new build failures:

- buildbot: log was empty
- (python39Packages.buildbot): log was empty
- buildbot-full: log was empty
- (python39Packages.buildbot-full): log was empty
- buildbot-ui: log was empty
- (python39Packages.buildbot-ui): log was empty

49 packages built:

- ankisyncd
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- errbot
- libceph
- python38Packages.WSME
- python38Packages.beaker
- python38Packages.buildbot
- python38Packages.buildbot-full
- python38Packages.buildbot-ui
- python38Packages.cornice
- python38Packages.deform
- python38Packages.nplusone
- python38Packages.pecan
- python38Packages.pypiserver
- python38Packages.pypugjs
- python38Packages.pyramid
- python38Packages.pyramid_beaker
- python38Packages.pyramid_chameleon
- python38Packages.pyramid_exclog
- python38Packages.pyramid_hawkauth
- python38Packages.pyramid_jinja2
- python38Packages.pyramid_mako
- python38Packages.pyramid_multiauth
- python38Packages.webargs
- python38Packages.webtest
- python38Packages.webtest-aiohttp
- python39Packages.beaker
- python39Packages.cornice
- python39Packages.deform
- python39Packages.nplusone
- python39Packages.pecan
- python39Packages.pypiserver
- python39Packages.pypugjs
- python39Packages.pyramid
- python39Packages.pyramid_beaker
- python39Packages.pyramid_chameleon
- python39Packages.pyramid_exclog
- python39Packages.pyramid_hawkauth
- python39Packages.pyramid_jinja2
- python39Packages.pyramid_mako
- python39Packages.pyramid_multiauth
- python39Packages.webargs
- python39Packages.webtest
- python39Packages.webtest-aiohttp
- qemu_full
- sambaFull (samba4Full)
- zerobin
