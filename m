From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix build when desktop file does not exist
Date: Mon, 25 Jan 2021 09:35:13 +0000
Message-ID: <110721.c766683999@nixpkgs.nixlore.dev>
In-Reply-To: <110721@nixpkgs.nixlore.dev>
References: <110721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110721#issuecomment-766683999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 110721` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- multibootusb
- python37Packages.guestfs
- python38Packages.guestfs
- python39Packages.guestfs
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light

  8 packages failed to build:

- cot (python38Packages.cot)
- out-of-tree
- python37Packages.cot
- python39Packages.cot
- qemu
- qemu-utils
- qemu_kvm
- qemu_test
