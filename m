From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdlog: 1.8.5 -> 1.9.2
Date: Sun, 07 Nov 2021 22:02:42 +0000
Message-ID: <145006.c962688192@nixpkgs.nixlore.dev>
In-Reply-To: <145006@nixpkgs.nixlore.dev>
References: <145006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145006#issuecomment-962688192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 145006` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- lizardfs

  4 packages failed to build and already failed to build on hydra master:

- python38Packages.qiskit: log was empty
- python38Packages.qiskit-aqua: log was empty
- python39Packages.qiskit: log was empty
- python39Packages.qiskit-aqua: log was empty

  1 package failed to build and are new build failure:

- nrfutil: log was empty

39 packages built:

- bear
- cherrytree
- far2l
- gerbera
- hal-hardware-analyzer
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-genplus
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-sftp
- mtxclient
- nheko
- openroad
- pc-ble-driver
- python38Packages.pc-ble-driver-py
- python38Packages.qiskit-aer
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python39Packages.pc-ble-driver-py
- python39Packages.qiskit-aer
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- spdlog (spdlog_1)
- vowpal-wabbit
- waybar
