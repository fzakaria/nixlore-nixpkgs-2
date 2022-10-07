From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_kernelPackages.nvidia=5Fx11=5Fvulkan=5Fbeta:_51?= =?utf-8?q?5.49.15_=E2=86=92_515.49.24?=
Date: Fri, 07 Oct 2022 21:31:53 +0000
Message-ID: <194972.c1272102840@nixpkgs.nixlore.dev>
In-Reply-To: <194972@nixpkgs.nixlore.dev>
References: <194972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194972#issuecomment-1272102840
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 194972` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.nvidia_x11_vulkan_beta
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_vulkan_beta_open
- linuxPackages_hardkernel_latest.nvidia_x11_vulkan_beta
- linuxPackages_hardkernel_latest.nvidia_x11_vulkan_beta_open

  42 packages built:

- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta_open
- linuxPackages_4_14_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_4_14_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta_open
- linuxPackages_4_19_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_4_19_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_4_9.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_4_9.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta_open)
- linuxPackages.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta)
- linuxPackages.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open)
- linuxPackages_hardened.nvidia_x11_vulkan_beta (linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_hardened.nvidia_x11_vulkan_beta_open (linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_5_19.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_19.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_19_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_19_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta_open
- linuxPackages_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_0.nvidia_x11_vulkan_beta)
- linuxPackages_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_0.nvidia_x11_vulkan_beta_open)
- linuxPackages_latest-libre.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta)
- linuxPackages_latest-libre.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta_open)
- linuxPackages-libre.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta)
- linuxPackages-libre.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta_open)
- linuxPackages_lqx.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta)
- linuxPackages_lqx.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta_open)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod_tt.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod_tt.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod_tt.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_tt.nvidia_x11_vulkan_beta_open)
- linuxPackages_zen.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta)
- linuxPackages_zen.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open)
