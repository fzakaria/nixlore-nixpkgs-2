From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i686 Clang Cross Compilation fixes: Tracker
Date: Fri, 14 Oct 2022 12:36:58 +0000
Message-ID: <195967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195967
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is a tracking issue for several bugfixes on different derivations when cross-compiling for `i686` or with a `clang`-only toolchain (`useLLVM = true`). 

cc/ @Ericson2314 

- `musl` (#195969)
- `libvorbis` (#195968)
- `cc-wrapper` (#196013)
- `audiofile` (#195971)
- `apparmor` (#195972)
- `gnu-efi` (#195974)
- `libnftnl` (#195975)
- `LLVM` (#196006, #196008, #196023)
- `dbus` (#195977)
- `pulseaudio` (#195979)
- `SDL`(#195981)
- `elfutils` (#195980)
- `pkgsi686Linux` (#195983)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195967
