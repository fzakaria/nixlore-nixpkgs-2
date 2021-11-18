From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_5_15.ddcci-driver: fix build
Date: Thu, 18 Nov 2021 06:38:12 +0000
Message-ID: <146465.c972580520@nixpkgs.nixlore.dev>
In-Reply-To: <146465@nixpkgs.nixlore.dev>
References: <146465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146465#issuecomment-972580520
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 146465` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_14.ddcci-driver
- linuxKernel.packages.linux_4_14_hardened.ddcci-driver
- linuxKernel.packages.linux_4_19.ddcci-driver
- linuxKernel.packages.linux_4_19_hardened.ddcci-driver
- linuxKernel.packages.linux_4_4.ddcci-driver
- linuxKernel.packages.linux_4_9.ddcci-driver

  14 packages built:

- linuxKernel.packages.linux_5_10.ddcci-driver
- linuxKernel.packages.linux_hardened.ddcci-driver (linuxKernel.packages.linux_5_10_hardened.ddcci-driver)
- linuxKernel.packages.linux_5_14.ddcci-driver
- linuxKernel.packages.linux_5_14_hardened.ddcci-driver
- linuxKernel.packages.linux_5_15.ddcci-driver
- linuxKernel.packages.linux_5_15_hardened.ddcci-driver
- linuxKernel.packages.linux_5_4.ddcci-driver
- linuxKernel.packages.linux_5_4_hardened.ddcci-driver
- linuxKernel.packages.linux_latest_libre.ddcci-driver
- linuxKernel.packages.linux_libre.ddcci-driver
- linuxKernel.packages.linux_lqx.ddcci-driver
- linuxKernel.packages.linux_testing_bcachefs.ddcci-driver
- linuxKernel.packages.linux_xanmod.ddcci-driver
- linuxKernel.packages.linux_zen.ddcci-driver
