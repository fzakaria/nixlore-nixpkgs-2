From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: pkgs.pkgconfig -> pkgs.pkg-config, move pkgconfig to alias.nix
Date: Tue, 19 Jan 2021 07:24:21 +0000
Message-ID: <109887.c762654398@nixpkgs.nixlore.dev>
In-Reply-To: <109887@nixpkgs.nixlore.dev>
References: <109887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109887#issuecomment-762654398
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no new failures

```
https://github.com/NixOS/nixpkgs/pull/109887

1 package marked as broken and skipped:
rapcad

8 packages failed to build:
batctl houdini influxdb2 libjson-rpc-cpp php73Extensions.imagick php74Extensions.imagick php80Extensions.imagick quartus-prime-lite

61 packages built:
appimage-run arduino-ci arduino-cli bitscope.chart bitscope.console bitscope.display bitscope.dso bitscope.logic bitscope.meter bitscope.proto bitscope.server blas-reference clonehero cloudcompare conda dropbox dropbox-cli esphome fahclient flutter flutter-beta flutter-dev hover imagemagick7 imagemagick7Big imagemagick7_light ldgallery left4gore-bin libsForQt5.dxflib libsForQt512.dxflib libsForQt514.dxflib libtensorflow-bin lightworks mate.caja-dropbox paperless pkgconfig pkgconfigUpstream platformio plex portmod python37Packages.SQLAlchemy-ImageAttach python37Packages.Wand python37Packages.fenics python37Packages.goocalendar python38Packages.SQLAlchemy-ImageAttach python38Packages.Wand python38Packages.fenics python38Packages.goocalendar python39Packages.SQLAlchemy-ImageAttach python39Packages.Wand python39Packages.fenics python39Packages.goocalendar radare2-cutter saga sidequest tryton vapoursynth vapoursynth-editor vapoursynth-mvtools vmware-horizon-client zulip
```

EDIT: I lied, the spam from houdini and quartus made it appear that packages were failing for other reasons
