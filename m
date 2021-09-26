From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2021-09-26
Date: Sun, 26 Sep 2021 17:50:20 +0000
Message-ID: <139554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139554
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another iteration is here (docs): https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents (soon)

By eyeball, we have bumps for:
- imagemagick
- eigen
- mandoc
- python3.sqlalchemy
- gd (to 2.3.2)
- texinfo
- linuxHeaders
- pcre2
- gdb
- xmrig
- libva
- valgrind

as well as:
- imagemagick JPEG XL build option
- mandoc fixes
- llvm_5 fixes
- xcbuild build fix
- {cc,binutils}-wrapper fixes
- autoPatchelfHook fixups
- mesa OpenCL support
- qt5 deps

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139554
base-commit: 0fced4d91964396400d37f2022326d019e9bbf32
