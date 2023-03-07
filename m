From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_2.nvidia_x11_legacy470: add patch
Date: Tue, 07 Mar 2023 18:04:29 +0000
Message-ID: <220003.c1458606064@nixpkgs.nixlore.dev>
In-Reply-To: <220003@nixpkgs.nixlore.dev>
References: <220003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220003#issuecomment-1458606064
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 220003` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470
- linuxPackages_5_4_hardened.nvidia_x11_legacy470
- linuxPackages_hardkernel_latest.nvidia_x11_legacy470

  19 packages built:

- linuxKernel.packages.linux_4_14.nvidia_x11_legacy470
- linuxPackages_4_14_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy470)
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy470
- linuxPackages_4_19_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy470)
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy470
- linuxPackages_5_10_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy470)
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy470
- linuxPackages_5_15_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy470)
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy470
- linuxPackages.nvidia_x11_legacy470 (linuxKernel.packages.linux_6_1.nvidia_x11_legacy470)
- linuxPackages_hardened.nvidia_x11_legacy470 (linuxPackages_6_1_hardened.nvidia_x11_legacy470)
- linuxPackages_latest.nvidia_x11_legacy470 (linuxKernel.packages.linux_6_2.nvidia_x11_legacy470)
- linuxPackages_latest-libre.nvidia_x11_legacy470 (linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy470)
- linuxPackages-libre.nvidia_x11_legacy470 (linuxKernel.packages.linux_libre.nvidia_x11_legacy470)
- linuxPackages_lqx.nvidia_x11_legacy470 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy470)
- linuxPackages_testing_bcachefs.nvidia_x11_legacy470 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy470)
- linuxPackages_xanmod.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470)
- linuxPackages_xanmod_latest.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470 ,linuxPackages_xanmod_stable.nvidia_x11_legacy470)
- linuxPackages_zen.nvidia_x11_legacy470 (linuxKernel.packages.linux_zen.nvidia_x11_legacy470)
