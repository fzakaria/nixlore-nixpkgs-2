From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: 6.8.0 -> 7.0.0
Date: Tue, 26 Jan 2021 21:09:48 +0000
Message-ID: <110874.c767829466@nixpkgs.nixlore.dev>
In-Reply-To: <110874@nixpkgs.nixlore.dev>
References: <110874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110874#issuecomment-767829466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110874` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

7 packages marked as broken and skipped:

- collectd
- collectd-data
- python37Packages.guestfs
- python38Packages.guestfs
- python39Packages.guestfs
- terraform-full
- virt-manager-qt

  2 packages failed to build and are new build failures:

- perl530Packages.SysVirt: log https://termbin.com/ecc1 <https://termbin.com/ecc1>
- perl532Packages.SysVirt: log https://termbin.com/aqoy <https://termbin.com/aqoy>

6 packages built:

- docker-machine-kvm
- haskellPackages.libvirt-hs
- libvirt
- python37Packages.libvirt
- python38Packages.libvirt
- python39Packages.libvirt
