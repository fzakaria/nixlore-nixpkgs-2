From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkrg: 0.9.5 -> 0.9.6
Date: Mon, 15 May 2023 21:58:48 +0000
Message-ID: <232099.c1548660113@nixpkgs.nixlore.dev>
In-Reply-To: <232099@nixpkgs.nixlore.dev>
References: <232099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232099#issuecomment-1548660113
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- linuxKernel.packages.linux_4_14.lkrg
- linuxKernel.packages.linux_4_14_hardened.lkrg
- linuxKernel.packages.linux_4_19.lkrg
- linuxKernel.packages.linux_4_19_hardened.lkrg
- linuxKernel.packages.linux_5_4.lkrg
- linuxKernel.packages.linux_5_4_hardened.lkrg

  15 packages built:

- linuxKernel.packages.linux_5_10.lkrg
- linuxKernel.packages.linux_5_10_hardened.lkrg
- linuxKernel.packages.linux_5_15.lkrg
- linuxKernel.packages.linux_5_15_hardened.lkrg
- linuxKernel.packages.linux_6_1.lkrg
- linuxKernel.packages.linux_hardened.lkrg (linuxKernel.packages.linux_6_1_hardened.lkrg)
- linuxKernel.packages.linux_6_2.lkrg
- linuxKernel.packages.linux_6_3.lkrg
- linuxKernel.packages.linux_latest_libre.lkrg
- linuxKernel.packages.linux_libre.lkrg
- linuxKernel.packages.linux_lqx.lkrg
- linuxKernel.packages.linux_testing_bcachefs.lkrg
- linuxKernel.packages.linux_xanmod.lkrg
- linuxKernel.packages.linux_xanmod_latest.lkrg (linuxKernel.packages.linux_xanmod_stable.lkrg)
- linuxKernel.packages.linux_zen.lkrg
