From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.paste: disable failing test on Python 3.11
Date: Thu, 23 Feb 2023 00:36:39 +0000
Message-ID: <217499.c1441068193@nixpkgs.nixlore.dev>
In-Reply-To: <217499@nixpkgs.nixlore.dev>
References: <217499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217499#issuecomment-1441068193
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 217499` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- devpi-client
- python310Packages.cypherpunkpay
- python310Packages.pyramid_hawkauth
- python311Packages.buildbot
- python311Packages.buildbot-full
- python311Packages.buildbot-ui
- python311Packages.cypherpunkpay
- python311Packages.pyramid_hawkauth
- python311Packages.splinter
- python311Packages.zope-testbrowser

  64 packages built:

- ankisyncd
- buildbot (python310Packages.buildbot)
- buildbot-full (python310Packages.buildbot-full)
- buildbot-ui (python310Packages.buildbot-ui)
- ceph
- ceph-client
- ceph-csi
- devpi-server
- errbot
- gnomecast
- libceph
- pypiserver (python310Packages.pypiserver)
- python310Packages.aiohttp-apispec
- python310Packages.cornice
- python310Packages.deform
- python310Packages.nplusone
- python310Packages.paste
- python310Packages.pastedeploy
- python310Packages.pastescript
- python310Packages.pecan
- python310Packages.plaster-pastedeploy
- python310Packages.pypugjs
- python310Packages.pyramid
- python310Packages.pyramid_chameleon
- python310Packages.pyramid_exclog
- python310Packages.pyramid_jinja2
- python310Packages.pyramid_mako
- python310Packages.pyramid_multiauth
- python310Packages.splinter
- python310Packages.sqlobject
- python310Packages.swift
- python310Packages.webargs
- python310Packages.webdav4
- python310Packages.webtest
- python310Packages.webtest-aiohttp
- python310Packages.wsgidav
- python310Packages.zope-testbrowser
- python311Packages.aiohttp-apispec
- python311Packages.cornice
- python311Packages.deform
- python311Packages.nplusone
- python311Packages.paste
- python311Packages.pastedeploy
- python311Packages.pastescript
- python311Packages.pecan
- python311Packages.plaster-pastedeploy
- python311Packages.pypiserver
- python311Packages.pypugjs
- python311Packages.pyramid
- python311Packages.pyramid_chameleon
- python311Packages.pyramid_exclog
- python311Packages.pyramid_jinja2
- python311Packages.pyramid_mako
- python311Packages.pyramid_multiauth
- python311Packages.sqlobject
- python311Packages.swift
- python311Packages.webargs
- python311Packages.webdav4
- python311Packages.webtest
- python311Packages.webtest-aiohttp
- python311Packages.wsgidav
- qemu_full
- samba4Full
- tribler
