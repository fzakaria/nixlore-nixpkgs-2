From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: add darwin support
Date: Thu, 29 Dec 2022 16:29:02 +0000
Message-ID: <207465.c1367447763@nixpkgs.nixlore.dev>
In-Reply-To: <207465@nixpkgs.nixlore.dev>
References: <207465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207465#issuecomment-1367447763
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 207465` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  23 packages marked as broken and skipped:

- arcanPackages.arcan
- arcanPackages.xarcan
- kaffeine
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.joystick
- kodiPackages.libretro
- kodiPackages.libretro-genplus
- kodiPackages.libretro-mgba
- kodiPackages.libretro-snes9x
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-sftp
- kodiPackages.visualization-waveform
- python310Packages.python-vlc
- python39Packages.python-vlc
- qemu_full
- sanoid
- zpool-auto-expand-partitions

  7 packages built:

- darwin.builder
- enum4linux
- enum4linux-ng
- python310Packages.pysmbc
- python39Packages.pysmbc
- samba (samba4)
- sambaFull (samba4Full)
