From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 515.65.01 -> 515.76
Date: Wed, 21 Sep 2022 13:53:33 +0000
Message-ID: <192185.c1253746079@nixpkgs.nixlore.dev>
In-Reply-To: <192185@nixpkgs.nixlore.dev>
References: <192185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192185#issuecomment-1253746079
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 192185` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- bumblebee
- linuxKernel.packages.hardkernel_4_14.nvidia_x11
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_beta
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_beta_open
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_production
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_production_open
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_stable_open
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta_open
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_production
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_production_open
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_stable_open
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11_beta
- linuxPackages_hardkernel_latest.nvidia_x11_beta_open
- linuxPackages_hardkernel_latest.nvidia_x11_production
- linuxPackages_hardkernel_latest.nvidia_x11_production_open
- linuxPackages_hardkernel_latest.nvidia_x11_stable_open
- linuxPackages_testing_bcachefs.nvidia_x11
- linuxPackages_testing_bcachefs.nvidia_x11_beta
- linuxPackages_testing_bcachefs.nvidia_x11_beta_open
- linuxPackages_testing_bcachefs.nvidia_x11_production
- linuxPackages_testing_bcachefs.nvidia_x11_production_open
- linuxPackages_testing_bcachefs.nvidia_x11_stable_open

  47 packages built:

- bottles
- geekbench (geekbench5)
- geekbench4
- gl-gsync-demo
- gwe
- linuxKernel.packages.linux_4_14.nvidia_x11 (linuxKernel.packages.linux_4_14.nvidia_x11_beta ,linuxKernel.packages.linux_4_14.nvidia_x11_production)
- linuxKernel.packages.linux_4_14.nvidia_x11_beta_open (linuxKernel.packages.linux_4_14.nvidia_x11_production_open ,linuxKernel.packages.linux_4_14.nvidia_x11_stable_open)
- linuxPackages_4_14_hardened.nvidia_x11 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11 ,linuxPackages_4_14_hardened.nvidia_x11_beta ,linuxPackages_4_14_hardened.nvidia_x11_production)
- linuxPackages_4_14_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta_open ,linuxPackages_4_14_hardened.nvidia_x11_production_open ,linuxPackages_4_14_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_4_19.nvidia_x11 (linuxKernel.packages.linux_4_19.nvidia_x11_beta ,linuxKernel.packages.linux_4_19.nvidia_x11_production)
- linuxKernel.packages.linux_4_19.nvidia_x11_beta_open (linuxKernel.packages.linux_4_19.nvidia_x11_production_open ,linuxKernel.packages.linux_4_19.nvidia_x11_stable_open)
- linuxPackages_4_19_hardened.nvidia_x11 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11 ,linuxPackages_4_19_hardened.nvidia_x11_beta ,linuxPackages_4_19_hardened.nvidia_x11_production)
- linuxPackages_4_19_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta_open ,linuxPackages_4_19_hardened.nvidia_x11_production_open ,linuxPackages_4_19_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_4_9.nvidia_x11 (linuxKernel.packages.linux_4_9.nvidia_x11_beta ,linuxKernel.packages.linux_4_9.nvidia_x11_production)
- linuxKernel.packages.linux_4_9.nvidia_x11_beta_open (linuxKernel.packages.linux_4_9.nvidia_x11_production_open ,linuxKernel.packages.linux_4_9.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_10.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11_beta ,linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10.nvidia_x11_production_open ,linuxKernel.packages.linux_5_10.nvidia_x11_stable_open)
- linuxPackages_5_10_hardened.nvidia_x11 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11 ,linuxPackages_5_10_hardened.nvidia_x11_beta ,linuxPackages_5_10_hardened.nvidia_x11_production)
- linuxPackages_5_10_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open ,linuxPackages_5_10_hardened.nvidia_x11_production_open ,linuxPackages_5_10_hardened.nvidia_x11_stable_open)
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11 ,linuxPackages.nvidia_x11_beta ,linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15.nvidia_x11_beta_open ,linuxPackages.nvidia_x11_production_open ,linuxPackages.nvidia_x11_stable_open)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_5_15_hardened.nvidia_x11 ,linuxPackages_hardened.nvidia_x11_beta ,linuxPackages_hardened.nvidia_x11_production)
- linuxPackages_hardened.nvidia_x11_beta_open (linuxPackages_5_15_hardened.nvidia_x11_beta_open ,linuxPackages_hardened.nvidia_x11_production_open ,linuxPackages_hardened.nvidia_x11_stable_open)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_5_19.nvidia_x11 ,linuxPackages_latest.nvidia_x11_beta ,linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_5_19.nvidia_x11_beta_open ,linuxPackages_latest.nvidia_x11_production_open ,linuxPackages_latest.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_4.nvidia_x11 (linuxKernel.packages.linux_5_4.nvidia_x11_beta ,linuxKernel.packages.linux_5_4.nvidia_x11_production)
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open (linuxKernel.packages.linux_5_4.nvidia_x11_production_open ,linuxKernel.packages.linux_5_4.nvidia_x11_stable_open)
- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11 ,linuxPackages_latest-libre.nvidia_x11_beta ,linuxPackages_latest-libre.nvidia_x11_production)
- linuxPackages_latest-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open ,linuxPackages_latest-libre.nvidia_x11_production_open ,linuxPackages_latest-libre.nvidia_x11_stable_open)
- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11 ,linuxPackages-libre.nvidia_x11_beta ,linuxPackages-libre.nvidia_x11_production)
- linuxPackages-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_libre.nvidia_x11_beta_open ,linuxPackages-libre.nvidia_x11_production_open ,linuxPackages-libre.nvidia_x11_stable_open)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11 ,linuxPackages_lqx.nvidia_x11_beta ,linuxPackages_lqx.nvidia_x11_production)
- linuxPackages_lqx.nvidia_x11_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_beta_open ,linuxPackages_lqx.nvidia_x11_production_open ,linuxPackages_lqx.nvidia_x11_stable_open)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11 ,linuxPackages_xanmod.nvidia_x11_beta ,linuxPackages_xanmod.nvidia_x11_production)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open ,linuxPackages_xanmod.nvidia_x11_production_open ,linuxPackages_xanmod.nvidia_x11_stable_open)
- linuxPackages_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11 ,linuxPackages_xanmod_latest.nvidia_x11_beta ,linuxPackages_xanmod_latest.nvidia_x11_production)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open ,linuxPackages_xanmod_latest.nvidia_x11_production_open ,linuxPackages_xanmod_latest.nvidia_x11_stable_open)
- linuxPackages_xanmod_tt.nvidia_x11 (linuxKernel.packages.linux_xanmod_tt.nvidia_x11 ,linuxPackages_xanmod_tt.nvidia_x11_beta ,linuxPackages_xanmod_tt.nvidia_x11_production)
- linuxPackages_xanmod_tt.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_tt.nvidia_x11_beta_open ,linuxPackages_xanmod_tt.nvidia_x11_production_open ,linuxPackages_xanmod_tt.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11 ,linuxPackages_zen.nvidia_x11_beta ,linuxPackages_zen.nvidia_x11_production)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open ,linuxPackages_zen.nvidia_x11_production_open ,linuxPackages_zen.nvidia_x11_stable_open)
- mangohud
- monitor
- nvfancontrol
- primus
- psensor
- xpraWithNvenc
