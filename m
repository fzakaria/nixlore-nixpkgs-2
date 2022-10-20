From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkrg: init at 0.9.5
Date: Thu, 20 Oct 2022 14:16:54 +0000
Message-ID: <159830.c1285627249@nixpkgs.nixlore.dev>
In-Reply-To: <159830@nixpkgs.nixlore.dev>
References: <159830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159830#issuecomment-1285627249
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 159830` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.lkrg
- linuxKernel.packages.linux_4_14.lkrg
- linuxKernel.packages.linux_4_14_hardened.lkrg
- linuxKernel.packages.linux_4_19.lkrg
- linuxKernel.packages.linux_4_19_hardened.lkrg
- linuxKernel.packages.linux_4_9.lkrg
- linuxKernel.packages.linux_5_4.lkrg
- linuxPackages_4_14_hardened.lkrg
- linuxPackages_4_19_hardened.lkrg
- linuxPackages_hardkernel_latest.lkrg

  16 packages built:

- linuxKernel.packages.linux_5_10.lkrg
- linuxPackages_5_10_hardened.lkrg (linuxKernel.packages.linux_5_10_hardened.lkrg)
- linuxPackages.lkrg (linuxKernel.packages.linux_5_15.lkrg)
- linuxPackages_hardened.lkrg (linuxPackages_5_15_hardened.lkrg)
- linuxKernel.packages.linux_5_19.lkrg
- linuxKernel.packages.linux_5_19_hardened.lkrg
- linuxPackages_latest.lkrg (linuxKernel.packages.linux_6_0.lkrg)
- linuxPackages_latest-libre.lkrg (linuxKernel.packages.linux_latest_libre.lkrg)
- linuxPackages-libre.lkrg (linuxKernel.packages.linux_libre.lkrg)
- linuxPackages_lqx.lkrg (linuxKernel.packages.linux_lqx.lkrg)
- linuxPackages_testing_bcachefs.lkrg (linuxKernel.packages.linux_testing_bcachefs.lkrg)
- linuxPackages_xanmod.lkrg (linuxKernel.packages.linux_xanmod.lkrg)
- linuxPackages_xanmod_latest.lkrg (linuxKernel.packages.linux_xanmod_latest.lkrg)
- linuxPackages_xanmod_stable.lkrg (linuxKernel.packages.linux_xanmod_stable.lkrg)
- linuxPackages_xanmod_tt.lkrg (linuxKernel.packages.linux_xanmod_tt.lkrg)
- linuxPackages_zen.lkrg (linuxKernel.packages.linux_zen.lkrg)
