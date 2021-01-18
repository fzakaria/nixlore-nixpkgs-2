From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8125: 9.003.05 -> 9.004.01
Date: Mon, 18 Jan 2021 00:18:01 +0000
Message-ID: <106936.c761906849@nixpkgs.nixlore.dev>
In-Reply-To: <106936@nixpkgs.nixlore.dev>
References: <106936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106936#issuecomment-761906849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 106936` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

11 packages marked as broken and skipped:

- linuxPackages_5_10.r8125
- linuxPackages_5_9.r8125
- linuxPackages_hardkernel_4_14.r8125
- linuxPackages_hardkernel_latest.r8125
- linuxPackages_latest-libre.r8125
- linuxPackages_latest.r8125
- linuxPackages_latest_hardened.r8125
- linuxPackages_latest_xen_dom0.r8125
- linuxPackages_latest_xen_dom0_hardened.r8125
- linuxPackages_lqx.r8125
- linuxPackages_zen.r8125

  1 package failed to build and are new build failure:

- linuxPackages-libre.r8125: log was empty

9 packages built:

- linuxPackages.r8125 (linuxPackages_5_4.r8125)
- linuxPackages_4_14.r8125
- linuxPackages_4_19.r8125
- linuxPackages_4_4.r8125
- linuxPackages_4_9.r8125
- linuxPackages_hardened.r8125
- linuxPackages_testing_bcachefs.r8125
- linuxPackages_xen_dom0.r8125
- linuxPackages_xen_dom0_hardened.r8125
