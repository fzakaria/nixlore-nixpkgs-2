From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scons.setupHook: enable parallel builds by default
Date: Tue, 24 Dec 2024 09:53:34 +0000
Message-ID: <198704.c2560922132@nixpkgs.nixlore.dev>
In-Reply-To: <198704@nixpkgs.nixlore.dev>
References: <198704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198704#issuecomment-2560922132
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Abridged nixpkgs-review, many rebuilds that are deps of these packages. Full review too large to run locally.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 198704`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga

  :white_check_mark: 29 packages built:

- calibre
- firefox
- firefox-beta
- firefox-beta-bin
- firefox-beta-bin-unwrapped
- firefox-bin
- firefox-bin-unwrapped
- firefox-devedition
- firefox-devedition-bin
- firefox-devedition-bin-unwrapped
- firefox-esr
- firefox-mobile
- firefoxpwa
- qemu
- qemu.debug
- qemu.doc
- qemu.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.doc
- qemu_kvm.ga
- syncthingtray
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxKvm
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc
