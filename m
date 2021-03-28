From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer: 2.9.0 -> 3.0.0
Date: Sun, 28 Mar 2021 16:32:52 +0000
Message-ID: <117746.c808921160@nixpkgs.nixlore.dev>
In-Reply-To: <117746@nixpkgs.nixlore.dev>
References: <117746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117746#issuecomment-808921160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117746` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- linuxPackages-libre.openrazer
- linuxPackages_hardkernel_4_14.openrazer
- linuxPackages_hardkernel_latest.openrazer
- linuxPackages_latest-libre.openrazer

  3 packages failed to build and already failed to build on hydra master:

- linuxPackages_4_14.openrazer: log was empty
- linuxPackages_4_4.openrazer: log was empty
- linuxPackages_4_9.openrazer: log was empty

17 packages built:

- linuxPackages.openrazer (linuxPackages_5_4.openrazer)
- linuxPackages_4_19.openrazer
- linuxPackages_5_10.openrazer
- linuxPackages_5_11.openrazer (linuxPackages_latest.openrazer)
- linuxPackages_hardened.openrazer
- linuxPackages_latest_hardened.openrazer
- linuxPackages_latest_xen_dom0.openrazer
- linuxPackages_latest_xen_dom0_hardened.openrazer
- linuxPackages_lqx.openrazer
- linuxPackages_testing_bcachefs.openrazer
- linuxPackages_xen_dom0.openrazer
- linuxPackages_xen_dom0_hardened.openrazer
- linuxPackages_zen.openrazer
- openrazer-daemon (python38Packages.openrazer-daemon)
- python38Packages.openrazer
- python39Packages.openrazer
- python39Packages.openrazer-daemon
