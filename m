From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?error_with_installing_ventoy-bin_=EF=BC=81?=
Date: Sun, 10 Oct 2021 05:47:33 +0000
Message-ID: <141158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141158
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building Nix...
building the system configuration...
trace: Warning: `stdenv.lib` is deprecated and will be removed in the next release. Please use `lib` instead. For more information see https://github.com/NixOS/nixpkgs/issues/108938
these 11 derivations will be built:
  /nix/store/izdksrqnj4cq1zd7z3hjvxsq6c4rxs7q-ventoy-bin-1.0.51.drv
  /nix/store/x3nvcabmka0s41h539nggc9i7fzl0yda-system-path.drv
  /nix/store/4v23xifzk3ls50cb8s5iqr1b4dw4jk9y-unit-polkit.service.drv
  /nix/store/ipn5s7m7pq0b54cmd3qc8ckzx0x0m9li-dbus-1.drv
  /nix/store/86pnv5cknkg52zkfxjavyfy6jxf2r1nw-unit-dbus.service.drv
  /nix/store/ww253ijjflpgni95xw1b7fnvgcy7nw5v-unit-dbus.service.drv
  /nix/store/kxlmdxscq3qyf7xqwv6l2kl1k0f24ziy-user-units.drv
  /nix/store/s5aiy9ma5whc1j0lbkvrkdyh0wi9vzxk-unit-systemd-fsck-.service.drv
  /nix/store/sgc0khy6k1smaa8yhwlbr8f71rnxg9lm-system-units.drv
  /nix/store/m2p9hba1sfz6dvfwk73zh7nj2md89j6i-etc.drv
  /nix/store/cvf40z4l6qlnjdh1mndx6ji22m1vbycz-nixos-system-prehonor-21.05.3468.92609f3d9bc.drv
building '/nix/store/izdksrqnj4cq1zd7z3hjvxsq6c4rxs7q-ventoy-bin-1.0.51.drv'...
unpacking sources
unpacking source archive /nix/store/azz6kjdqmmx1q5h1irbpy7y2l06z3qz5-ventoy-1.0.51-linux.tar.gz
source root is ventoy-1.0.51
setting SOURCE_DATE_EPOCH to timestamp 1628936032 of file ventoy-1.0.51/ventoy/version
patching sources
applying patch /nix/store/cmyd96dwg5mx9nb4p67rv5kgqps21548-sanitize.patch
patching file Ventoy2Disk.sh
patching file VentoyWeb.sh
patching file tool/VentoyWorker.sh
patching file tool/ventoy_lib.sh
applying patch /nix/store/580as2c596b5h8m9glpa602y3yngspik-fix-for-read-only-file-system.patch
patching file CreatePersistentImg.sh
patching file tool/VentoyWorker.sh
patch unexpectedly ends in middle of line
patch: **** malformed patch at line 117:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141158
