From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] Backport of displaylink 5.4.0
Date: Fri, 30 Apr 2021 00:36:05 +0000
Message-ID: <121176.c829717964@nixpkgs.nixlore.dev>
In-Reply-To: <121176@nixpkgs.nixlore.dev>
References: <121176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121176#issuecomment-829717964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 121176` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- linuxPackages_4_14.evdi
- linuxPackages_4_4.evdi
- linuxPackages_4_9.evdi
- linuxPackages_hardkernel_4_14.evdi
- linuxPackages_hardkernel_latest.evdi

  2 packages failed to build and are new build failures:

- displaylink: log was empty
- linuxPackages_latest-libre.evdi: log was empty

13 packages built:

- linuxPackages-libre.evdi
- linuxPackages.evdi (linuxPackages_5_4.evdi)
- linuxPackages_4_19.evdi
- linuxPackages_5_10.evdi
- linuxPackages_5_11.evdi (linuxPackages_latest.evdi)
- linuxPackages_hardened.evdi
- linuxPackages_latest_hardened.evdi
- linuxPackages_latest_xen_dom0.evdi
- linuxPackages_latest_xen_dom0_hardened.evdi
- linuxPackages_testing_bcachefs.evdi
- linuxPackages_xen_dom0.evdi
- linuxPackages_xen_dom0_hardened.evdi
- linuxPackages_zen.evdi
