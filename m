From: "alexbakker" <alexbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: get source from looking-glass.io
Date: Sat, 28 May 2022 11:46:53 +0000
Message-ID: <174984.c1140244748@nixpkgs.nixlore.dev>
In-Reply-To: <174984@nixpkgs.nixlore.dev>
References: <174984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174984#issuecomment-1140244748
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 174984` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.kvmfr
- linuxPackages_hardkernel_latest.kvmfr

  22 packages failed to build:

- linuxKernel.packages.linux_4_14.kvmfr
- linuxPackages_4_14_hardened.kvmfr (linuxKernel.packages.linux_4_14_hardened.kvmfr)
- linuxKernel.packages.linux_4_19.kvmfr
- linuxPackages_4_19_hardened.kvmfr (linuxKernel.packages.linux_4_19_hardened.kvmfr)
- linuxKernel.packages.linux_4_9.kvmfr
- linuxKernel.packages.linux_5_10.kvmfr
- linuxPackages_5_10_hardened.kvmfr (linuxKernel.packages.linux_5_10_hardened.kvmfr)
- linuxPackages.kvmfr (linuxKernel.packages.linux_5_15.kvmfr)
- linuxPackages_hardened.kvmfr (linuxPackages_5_15_hardened.kvmfr)
- linuxKernel.packages.linux_5_17.kvmfr
- linuxPackages_5_17_hardened.kvmfr (linuxKernel.packages.linux_5_17_hardened.kvmfr)
- linuxPackages_latest.kvmfr (linuxKernel.packages.linux_5_18.kvmfr)
- linuxKernel.packages.linux_5_4.kvmfr
- linuxPackages_5_4_hardened.kvmfr (linuxKernel.packages.linux_5_4_hardened.kvmfr)
- linuxPackages_latest-libre.kvmfr (linuxKernel.packages.linux_latest_libre.kvmfr)
- linuxPackages-libre.kvmfr (linuxKernel.packages.linux_libre.kvmfr)
- linuxPackages_lqx.kvmfr (linuxKernel.packages.linux_lqx.kvmfr)
- linuxPackages_testing_bcachefs.kvmfr (linuxKernel.packages.linux_testing_bcachefs.kvmfr)
- linuxPackages_xanmod.kvmfr (linuxKernel.packages.linux_xanmod.kvmfr)
- linuxPackages_xanmod_latest.kvmfr (linuxKernel.packages.linux_xanmod_latest.kvmfr)
- linuxPackages_zen.kvmfr (linuxKernel.packages.linux_zen.kvmfr)
- obs-studio-plugins.looking-glass-obs

  1 package built:

- looking-glass-client
