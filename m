From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.2.0-rc4 -> 2.2.0-rc5
Date: Sat, 07 Oct 2023 21:04:15 +0000
Message-ID: <259625.c1751817651@nixpkgs.nixlore.dev>
In-Reply-To: <259625@nixpkgs.nixlore.dev>
References: <259625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259625#issuecomment-1751817651
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Result of `nixpkgs-review pr 259625` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages built:

- linuxKernel.packages.linux_4_14.zfsUnstable
- linuxKernel.packages.linux_4_14_hardened.zfsUnstable
- linuxKernel.packages.linux_4_19.zfsUnstable
- linuxKernel.packages.linux_4_19_hardened.zfsUnstable
- linuxKernel.packages.linux_5_10.zfsUnstable
- linuxKernel.packages.linux_5_10_hardened.zfsUnstable
- linuxKernel.packages.linux_5_15.zfsUnstable
- linuxKernel.packages.linux_5_15_hardened.zfsUnstable
- linuxKernel.packages.linux_5_4.zfsUnstable
- linuxKernel.packages.linux_5_4_hardened.zfsUnstable
- linuxKernel.packages.linux_6_1.zfsUnstable
- linuxKernel.packages.linux_hardened.zfsUnstable (linuxKernel.packages.linux_6_1_hardened.zfsUnstable)
- linuxKernel.packages.linux_6_5.zfsUnstable
- linuxKernel.packages.linux_6_5_hardened.zfsUnstable
- linuxKernel.packages.linux_latest_libre.zfsUnstable
- linuxKernel.packages.linux_libre.zfsUnstable
- linuxKernel.packages.linux_lqx.zfsUnstable
- linuxKernel.packages.linux_testing_bcachefs.zfsUnstable
- linuxKernel.packages.linux_xanmod.zfsUnstable
- linuxKernel.packages.linux_xanmod_latest.zfsUnstable (linuxKernel.packages.linux_xanmod_stable.zfsUnstable)
- linuxKernel.packages.linux_zen.zfsUnstable
- zfsUnstable
- zfsUnstable.dev

-----

Result of `nixpkgs-review pr 259625` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_5.zfsUnstable
- linuxKernel.packages.linux_6_5_hardened.zfsUnstable
- linuxKernel.packages.linux_latest_libre.zfsUnstable
- linuxKernel.packages.linux_lqx.zfsUnstable
- linuxKernel.packages.linux_testing_bcachefs.zfsUnstable
- linuxKernel.packages.linux_xanmod.zfsUnstable
- linuxKernel.packages.linux_xanmod_latest.zfsUnstable
- linuxKernel.packages.linux_xanmod_stable.zfsUnstable
- linuxKernel.packages.linux_zen.zfsUnstable

  15 packages built:

- linuxKernel.packages.linux_4_14.zfsUnstable
- linuxKernel.packages.linux_4_14_hardened.zfsUnstable
- linuxKernel.packages.linux_4_19.zfsUnstable
- linuxKernel.packages.linux_4_19_hardened.zfsUnstable
- linuxKernel.packages.linux_5_10.zfsUnstable
- linuxKernel.packages.linux_5_10_hardened.zfsUnstable
- linuxKernel.packages.linux_5_15.zfsUnstable
- linuxKernel.packages.linux_5_15_hardened.zfsUnstable
- linuxKernel.packages.linux_5_4.zfsUnstable
- linuxKernel.packages.linux_5_4_hardened.zfsUnstable
- linuxKernel.packages.linux_6_1.zfsUnstable
- linuxKernel.packages.linux_hardened.zfsUnstable (linuxKernel.packages.li
nux_6_1_hardened.zfsUnstable)
- linuxKernel.packages.linux_libre.zfsUnstable
- zfsUnstable
- zfsUnstable.dev
