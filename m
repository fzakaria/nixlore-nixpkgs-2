From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-gpib: init at 4.3.6
Date: Thu, 03 Aug 2023 20:17:43 +0000
Message-ID: <245677.c1664594641@nixpkgs.nixlore.dev>
In-Reply-To: <245677@nixpkgs.nixlore.dev>
References: <245677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245677#issuecomment-1664594641
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 245677` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.linux-gpib
- linuxPackages_hardkernel_latest.linux-gpib

  22 packages built:

- linux-gpib
- linuxKernel.packages.linux_4_14.linux-gpib
- linuxPackages_4_14_hardened.linux-gpib (linuxKernel.packages.linux_4_14_hardened.linux-gpib)
- linuxKernel.packages.linux_4_19.linux-gpib
- linuxPackages_4_19_hardened.linux-gpib (linuxKernel.packages.linux_4_19_hardened.linux-gpib)
- linuxKernel.packages.linux_5_10.linux-gpib
- linuxPackages_5_10_hardened.linux-gpib (linuxKernel.packages.linux_5_10_hardened.linux-gpib)
- linuxKernel.packages.linux_5_15.linux-gpib
- linuxPackages_5_15_hardened.linux-gpib (linuxKernel.packages.linux_5_15_hardened.linux-gpib)
- linuxKernel.packages.linux_5_4.linux-gpib
- linuxPackages_5_4_hardened.linux-gpib (linuxKernel.packages.linux_5_4_hardened.linux-gpib)
- linuxPackages.linux-gpib (linuxKernel.packages.linux_6_1.linux-gpib)
- linuxPackages_hardened.linux-gpib (linuxPackages_6_1_hardened.linux-gpib)
- linuxPackages_latest.linux-gpib (linuxKernel.packages.linux_6_4.linux-gpib)
- linuxPackages_6_4_hardened.linux-gpib (linuxKernel.packages.linux_6_4_hardened.linux-gpib)
- linuxPackages_latest-libre.linux-gpib (linuxKernel.packages.linux_latest_libre.linux-gpib)
- linuxPackages-libre.linux-gpib (linuxKernel.packages.linux_libre.linux-gpib)
- linuxPackages_lqx.linux-gpib (linuxKernel.packages.linux_lqx.linux-gpib)
- linuxPackages_testing_bcachefs.linux-gpib (linuxKernel.packages.linux_testing_bcachefs.linux-gpib)
- linuxPackages_xanmod.linux-gpib (linuxKernel.packages.linux_xanmod.linux-gpib)
- linuxPackages_xanmod_latest.linux-gpib (linuxKernel.packages.linux_xanmod_latest.linux-gpib ,linuxPackages_xanmod_stable.linux-gpib)
- linuxPackages_zen.linux-gpib (linuxKernel.packages.linux_zen.linux-gpib)
