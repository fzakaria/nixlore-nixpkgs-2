From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice: darwin support
Date: Tue, 01 Nov 2022 15:20:27 +0000
Message-ID: <198257.c1298693537@nixpkgs.nixlore.dev>
In-Reply-To: <198257@nixpkgs.nixlore.dev>
References: <198257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198257#issuecomment-1298693537
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 198257` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- cot
- python310Packages.cot
- python310Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu_full
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- zpool-auto-expand-partitions

  1 package failed to build:

- out-of-tree

  9 packages built:

- appvm
- colima
- libgovirt
- lima
- qemu
- qemu-utils
- qemu_kvm
- spice
- virt-viewer
