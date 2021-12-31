From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python2Packages: remove superfluous overrides
Date: Fri, 31 Dec 2021 16:55:37 +0000
Message-ID: <152907.c1003417468@nixpkgs.nixlore.dev>
In-Reply-To: <152907@nixpkgs.nixlore.dev>
References: <152907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152907#issuecomment-1003417468
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 152907` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- bareos
- python38Packages.hug
- python39Packages.hug

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  2 packages failed to build:

- gns3-server
- python38Packages.mailman

  45 packages built:

- alerta-server
- bitbucket-cli
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- cura
- gns3-gui
- home-assistant
- libceph
- mailman
- moodle-dl
- moz-phab
- octavePackages.symbolic
- octoprint
- pylode
- python38Packages.WSME
- python38Packages.django-rq
- python38Packages.falcon
- python38Packages.jupyterlab
- python38Packages.jupyterlab-git
- python38Packages.jupyterlab_server
- python38Packages.jupytext
- python38Packages.openapi-core
- python38Packages.pecan
- python38Packages.sentry-sdk
- python38Packages.variants
- python38Packages.webargs
- python39Packages.django-rq
- python39Packages.falcon
- python39Packages.jupyterlab
- python39Packages.jupyterlab-git
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.mailman
- python39Packages.mailman-hyperkitty
- python39Packages.openapi-core
- python39Packages.pecan
- python39Packages.sentry-sdk
- python39Packages.variants
- python39Packages.webargs
- qemu_full
- rainbowstream
- sambaFull (samba4Full)
- tribler
- xenomapper

Failures on target branch.
