From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_vulkan_beta: 525.47.26 -> 525.47.27
Date: Fri, 16 Jun 2023 01:53:25 +0000
Message-ID: <237961.r1482608561@nixpkgs.nixlore.dev>
In-Reply-To: <237961@nixpkgs.nixlore.dev>
References: <237961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237961#pullrequestreview-1482608561
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 237961` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.nvidia_x11_vulkan_beta
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_vulkan_beta_open
- linuxPackages_hardkernel_latest.nvidia_x11_vulkan_beta
- linuxPackages_hardkernel_latest.nvidia_x11_vulkan_beta.bin
- linuxPackages_hardkernel_latest.nvidia_x11_vulkan_beta.firmware
- linuxPackages_hardkernel_latest.nvidia_x11_vulkan_beta.lib32
- linuxPackages_hardkernel_latest.nvidia_x11_vulkan_beta_open

  100 packages built:

- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta_open
- linuxPackages_4_14_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_4_14_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta.bin)
- linuxPackages_4_14_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_4_14_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_4_14_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta_open
- linuxPackages_4_19_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_4_19_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta.bin)
- linuxPackages_4_19_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_4_19_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_4_19_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.bin)
- linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.bin)
- linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta_open
- linuxPackages_5_4_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_5_4_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.bin)
- linuxPackages_5_4_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_5_4_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_5_4_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta_open)
- linuxPackages.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta)
- linuxPackages.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.bin)
- linuxPackages.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.firmware)
- linuxPackages.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.lib32)
- linuxPackages.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open)
- linuxPackages_hardened.nvidia_x11_vulkan_beta (linuxPackages_6_1_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_hardened.nvidia_x11_vulkan_beta.bin (linuxPackages_6_1_hardened.nvidia_x11_vulkan_beta.bin)
- linuxPackages_hardened.nvidia_x11_vulkan_beta.firmware (linuxPackages_6_1_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_hardened.nvidia_x11_vulkan_beta.lib32 (linuxPackages_6_1_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_hardened.nvidia_x11_vulkan_beta_open (linuxPackages_6_1_hardened.nvidia_x11_vulkan_beta_open)
- linuxPackages_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_3.nvidia_x11_vulkan_beta)
- linuxPackages_latest.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_3.nvidia_x11_vulkan_beta.bin)
- linuxPackages_latest.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_3.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_latest.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_3.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_3.nvidia_x11_vulkan_beta_open)
- linuxPackages_latest-libre.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta)
- linuxPackages_latest-libre.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta.bin)
- linuxPackages_latest-libre.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_latest-libre.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_latest-libre.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta_open)
- linuxPackages-libre.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta)
- linuxPackages-libre.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.bin)
- linuxPackages-libre.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.firmware)
- linuxPackages-libre.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.lib32)
- linuxPackages-libre.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta_open)
- linuxPackages_lqx.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.bin)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_lqx.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta_open)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta.bin)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.bin)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta ,linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.bin ,linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.bin)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.firmware ,linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.lib32 ,linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open ,linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta_open)
- linuxPackages_zen.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta)
- linuxPackages_zen.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.bin)
- linuxPackages_zen.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_zen.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_zen.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open)

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
