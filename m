From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.mwprocapture: 1.3.0.4236 -> 1.3.0.4328
Date: Thu, 16 Mar 2023 11:51:11 +0000
Message-ID: <221209.c1471812446@nixpkgs.nixlore.dev>
In-Reply-To: <221209@nixpkgs.nixlore.dev>
References: <221209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221209#issuecomment-1471812446
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 221209` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  28 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.mwprocapture
- linuxKernel.packages.linux_5_4_hardened.mwprocapture => dependency linux-5.4.234 is (already) broken
- linuxKernel.packages.linux_6_1.mwprocapture => builds OK
- linuxKernel.packages.linux_6_1_hardened.mwprocapture => builds OK
- linuxKernel.packages.linux_6_2.mwprocapture => builds OK
- linuxKernel.packages.linux_hardened.mwprocapture => builds OK
- linuxKernel.packages.linux_latest_libre.mwprocapture => builds OK
- linuxKernel.packages.linux_libre.mwprocapture
- linuxKernel.packages.linux_lqx.mwprocapture
- linuxKernel.packages.linux_testing_bcachefs.mwprocapture => builds OK
- linuxKernel.packages.linux_xanmod.mwprocapture
- linuxKernel.packages.linux_xanmod_latest.mwprocapture
- linuxKernel.packages.linux_xanmod_stable.mwprocapture
- linuxKernel.packages.linux_zen.mwprocapture
- linuxPackages-libre.mwprocapture
- linuxPackages.mwprocapture
- linuxPackages_5_4_hardened.mwprocapture
- linuxPackages_6_1_hardened.mwprocapture => builds OK
- linuxPackages_hardened.mwprocapture
- linuxPackages_hardkernel_latest.mwprocapture
- linuxPackages_latest-libre.mwprocapture
- linuxPackages_latest.mwprocapture
- linuxPackages_lqx.mwprocapture
- linuxPackages_testing_bcachefs.mwprocapture
- linuxPackages_xanmod.mwprocapture
- linuxPackages_xanmod_latest.mwprocapture
- linuxPackages_xanmod_stable.mwprocapture
- linuxPackages_zen.mwprocapture

  9 packages built:

- linuxKernel.packages.linux_4_14.mwprocapture
- linuxPackages_4_14_hardened.mwprocapture (linuxKernel.packages.linux_4_14_hardened.mwprocapture)
- linuxKernel.packages.linux_4_19.mwprocapture
- linuxPackages_4_19_hardened.mwprocapture (linuxKernel.packages.linux_4_19_hardened.mwprocapture)
- linuxKernel.packages.linux_5_10.mwprocapture
- linuxPackages_5_10_hardened.mwprocapture (linuxKernel.packages.linux_5_10_hardened.mwprocapture)
- linuxKernel.packages.linux_5_15.mwprocapture
- linuxPackages_5_15_hardened.mwprocapture (linuxKernel.packages.linux_5_15_hardened.mwprocapture)
- linuxKernel.packages.linux_5_4.mwprocapture
