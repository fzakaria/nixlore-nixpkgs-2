From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpupower: Inherit patches from kernel
Date: Fri, 24 Mar 2023 07:43:56 +0000
Message-ID: <222071.c1482382786@nixpkgs.nixlore.dev>
In-Reply-To: <222071@nixpkgs.nixlore.dev>
References: <222071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222071#issuecomment-1482382786
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 222071` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built:

- gnome.gnome-applets
- linuxPackages_hardkernel_latest.cpupower (linuxKernel.packages.hardkernel_4_14.cpupower)
- linuxKernel.packages.linux_4_14.cpupower
- linuxPackages_4_14_hardened.cpupower (linuxKernel.packages.linux_4_14_hardened.cpupower)
- linuxKernel.packages.linux_4_19.cpupower
- linuxPackages_4_19_hardened.cpupower (linuxKernel.packages.linux_4_19_hardened.cpupower)
- linuxKernel.packages.linux_5_10.cpupower
- linuxPackages_5_10_hardened.cpupower (linuxKernel.packages.linux_5_10_hardened.cpupower)
- linuxKernel.packages.linux_5_15.cpupower
- linuxPackages_5_15_hardened.cpupower (linuxKernel.packages.linux_5_15_hardened.cpupower)
- linuxKernel.packages.linux_5_4.cpupower
- linuxPackages_5_4_hardened.cpupower (linuxKernel.packages.linux_5_4_hardened.cpupower)
- linuxPackages.cpupower (linuxKernel.packages.linux_6_1.cpupower)
- linuxPackages_hardened.cpupower (linuxPackages_6_1_hardened.cpupower)
- linuxPackages_latest.cpupower (linuxKernel.packages.linux_6_2.cpupower)
- linuxPackages_latest-libre.cpupower (linuxKernel.packages.linux_latest_libre.cpupower)
- linuxPackages-libre.cpupower (linuxKernel.packages.linux_libre.cpupower)
- linuxPackages_lqx.cpupower (linuxKernel.packages.linux_lqx.cpupower)
- linuxPackages_testing_bcachefs.cpupower (linuxKernel.packages.linux_testing_bcachefs.cpupower)
- linuxPackages_xanmod.cpupower (linuxKernel.packages.linux_xanmod.cpupower)
- linuxPackages_xanmod_latest.cpupower (linuxKernel.packages.linux_xanmod_latest.cpupower ,linuxPackages_xanmod_stable.cpupower)
- linuxPackages_zen.cpupower (linuxKernel.packages.linux_zen.cpupower)
