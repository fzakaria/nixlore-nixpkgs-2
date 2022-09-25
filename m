From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.xpadneo: 0.9.4 -> 0.9.5
Date: Sun, 25 Sep 2022 13:09:23 +0000
Message-ID: <192154.c1257190991@nixpkgs.nixlore.dev>
In-Reply-To: <192154@nixpkgs.nixlore.dev>
References: <192154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192154#issuecomment-1257190991
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 192154` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.xpadneo
- linuxKernel.packages.linux_testing_bcachefs.xpadneo
- linuxPackages_hardkernel_latest.xpadneo
- linuxPackages_testing_bcachefs.xpadneo

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  18 packages built:

- linuxKernel.packages.linux_4_14.xpadneo
- linuxPackages_4_14_hardened.xpadneo (linuxKernel.packages.linux_4_14_hardened.xpadneo)
- linuxKernel.packages.linux_4_19.xpadneo
- linuxPackages_4_19_hardened.xpadneo (linuxKernel.packages.linux_4_19_hardened.xpadneo)
- linuxKernel.packages.linux_4_9.xpadneo
- linuxKernel.packages.linux_5_10.xpadneo
- linuxPackages_5_10_hardened.xpadneo (linuxKernel.packages.linux_5_10_hardened.xpadneo)
- linuxPackages.xpadneo (linuxKernel.packages.linux_5_15.xpadneo)
- linuxPackages_hardened.xpadneo (linuxPackages_5_15_hardened.xpadneo)
- linuxPackages_latest.xpadneo (linuxKernel.packages.linux_5_19.xpadneo)
- linuxKernel.packages.linux_5_4.xpadneo
- linuxPackages_latest-libre.xpadneo (linuxKernel.packages.linux_latest_libre.xpadneo)
- linuxPackages-libre.xpadneo (linuxKernel.packages.linux_libre.xpadneo)
- linuxPackages_lqx.xpadneo (linuxKernel.packages.linux_lqx.xpadneo)
- linuxPackages_xanmod.xpadneo (linuxKernel.packages.linux_xanmod.xpadneo)
- linuxPackages_xanmod_latest.xpadneo (linuxKernel.packages.linux_xanmod_latest.xpadneo)
- linuxPackages_xanmod_tt.xpadneo (linuxKernel.packages.linux_xanmod_tt.xpadneo)
- linuxPackages_zen.xpadneo (linuxKernel.packages.linux_zen.xpadneo)
