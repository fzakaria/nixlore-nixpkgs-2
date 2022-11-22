From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11: 515.86.01, 470.161.03, 390.157
Date: Tue, 22 Nov 2022 22:17:09 +0000
Message-ID: <202417.c1324307925@nixpkgs.nixlore.dev>
In-Reply-To: <202417@nixpkgs.nixlore.dev>
References: <202417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202417#issuecomment-1324307925
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 202417` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- bumblebee

  3 packages failed to build:

- bottles
- heroic
- mangohud

  73 packages built:

- linuxKernel.packages.linux_4_14.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_14.nvidia_x11_production
- linuxKernel.packages.linux_4_14.nvidia_x11_production_open
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_production
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_19.nvidia_x11_production
- linuxKernel.packages.linux_4_19.nvidia_x11_production_open
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_production
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_10.nvidia_x11_production
- linuxKernel.packages.linux_5_10.nvidia_x11_production_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_production
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_15.nvidia_x11_production
- linuxKernel.packages.linux_5_15.nvidia_x11_production_open
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy390)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy470)
- linuxKernel.packages.linux_hardened.nvidia_x11_production (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_production)
- linuxKernel.packages.linux_hardened.nvidia_x11_production_open (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_production_open)
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4.nvidia_x11_production
- linuxKernel.packages.linux_5_4.nvidia_x11_production_open
- linuxKernel.packages.linux_6_0.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_0.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_0.nvidia_x11_production
- linuxKernel.packages.linux_6_0.nvidia_x11_production_open
- linuxKernel.packages.linux_6_0_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_0_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_0_hardened.nvidia_x11_production
- linuxKernel.packages.linux_6_0_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy390
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy470
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production
- linuxKernel.packages.linux_latest_libre.nvidia_x11_production_open
- linuxKernel.packages.linux_libre.nvidia_x11_legacy390
- linuxKernel.packages.linux_libre.nvidia_x11_legacy470
- linuxKernel.packages.linux_libre.nvidia_x11_production
- linuxKernel.packages.linux_libre.nvidia_x11_production_open
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy390
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy470
- linuxKernel.packages.linux_lqx.nvidia_x11_production
- linuxKernel.packages.linux_lqx.nvidia_x11_production_open
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy390
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy470
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_production
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470
- linuxKernel.packages.linux_xanmod.nvidia_x11_production
- linuxKernel.packages.linux_xanmod.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy390)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy470)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production_open)
- linuxKernel.packages.linux_zen.nvidia_x11_legacy390
- linuxKernel.packages.linux_zen.nvidia_x11_legacy470
- linuxKernel.packages.linux_zen.nvidia_x11_production
- linuxKernel.packages.linux_zen.nvidia_x11_production_open
- primus
