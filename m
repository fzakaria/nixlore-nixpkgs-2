From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: Fix or comment where fetchFromGitHub fetches a commit which is not on a branch on the specified repo
Date: Tue, 26 Jan 2021 15:24:54 +0000
Message-ID: <110857.c767617861@nixpkgs.nixlore.dev>
In-Reply-To: <110857@nixpkgs.nixlore.dev>
References: <110857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110857#issuecomment-767617861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110857` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.acpi_call
- linuxPackages_hardkernel_latest.acpi_call

  2 packages failed to build and are new build failures:

- linuxPackages-libre.acpi_call: log was empty
- myrica: log https://termbin.com/7qn4 <https://termbin.com/7qn4>

25 packages built:

- gr-ais
- hdl-dump
- libretro.snes9x
- linuxPackages.acpi_call (linuxPackages_5_4.acpi_call)
- linuxPackages_4_14.acpi_call
- linuxPackages_4_19.acpi_call
- linuxPackages_4_4.acpi_call
- linuxPackages_4_9.acpi_call
- linuxPackages_5_10.acpi_call (linuxPackages_latest.acpi_call)
- linuxPackages_hardened.acpi_call
- linuxPackages_latest-libre.acpi_call
- linuxPackages_latest_hardened.acpi_call
- linuxPackages_latest_xen_dom0.acpi_call
- linuxPackages_latest_xen_dom0_hardened.acpi_call
- linuxPackages_lqx.acpi_call
- linuxPackages_testing_bcachefs.acpi_call
- linuxPackages_xen_dom0.acpi_call
- linuxPackages_xen_dom0_hardened.acpi_call
- linuxPackages_zen.acpi_call
- paperless
- python37Packages.nmigen-soc
- python38Packages.nmigen-soc
- python39Packages.nmigen-soc
- snipes
- usync
