From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8189fs: patch for 5.19.2 and 6.0
Date: Thu, 25 Aug 2022 23:09:41 +0000
Message-ID: <188332.c1227842403@nixpkgs.nixlore.dev>
In-Reply-To: <188332@nixpkgs.nixlore.dev>
References: <188332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188332#issuecomment-1227842403
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 188332` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.rtl8189fs
- linuxKernel.packages.linux_testing_bcachefs.rtl8189fs
- linuxPackages_hardkernel_latest.rtl8189fs
- linuxPackages_testing_bcachefs.rtl8189fs

  20 packages built:

- linuxKernel.packages.linux_4_14.rtl8189fs
- linuxPackages_4_14_hardened.rtl8189fs (linuxKernel.packages.linux_4_14_hardened.rtl8189fs)
- linuxKernel.packages.linux_4_19.rtl8189fs
- linuxPackages_4_19_hardened.rtl8189fs (linuxKernel.packages.linux_4_19_hardened.rtl8189fs)
- linuxKernel.packages.linux_4_9.rtl8189fs
- linuxKernel.packages.linux_5_10.rtl8189fs
- linuxPackages_5_10_hardened.rtl8189fs (linuxKernel.packages.linux_5_10_hardened.rtl8189fs)
- linuxPackages.rtl8189fs (linuxKernel.packages.linux_5_15.rtl8189fs)
- linuxPackages_hardened.rtl8189fs (linuxPackages_5_15_hardened.rtl8189fs)
- linuxKernel.packages.linux_5_18.rtl8189fs
- linuxPackages_5_18_hardened.rtl8189fs (linuxKernel.packages.linux_5_18_hardened.rtl8189fs)
- linuxPackages_latest.rtl8189fs (linuxKernel.packages.linux_5_19.rtl8189fs)
- linuxKernel.packages.linux_5_4.rtl8189fs
- linuxPackages_latest-libre.rtl8189fs (linuxKernel.packages.linux_latest_libre.rtl8189fs)
- linuxPackages-libre.rtl8189fs (linuxKernel.packages.linux_libre.rtl8189fs)
- linuxPackages_lqx.rtl8189fs (linuxKernel.packages.linux_lqx.rtl8189fs)
- linuxPackages_xanmod.rtl8189fs (linuxKernel.packages.linux_xanmod.rtl8189fs)
- linuxPackages_xanmod_latest.rtl8189fs (linuxKernel.packages.linux_xanmod_latest.rtl8189fs)
- linuxPackages_xanmod_tt.rtl8189fs (linuxKernel.packages.linux_xanmod_tt.rtl8189fs)
- linuxPackages_zen.rtl8189fs (linuxKernel.packages.linux_zen.rtl8189fs)
