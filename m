From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 470.74 -> 495.44
Date: Tue, 26 Oct 2021 19:42:30 +0000
Message-ID: <143028.c952261060@nixpkgs.nixlore.dev>
In-Reply-To: <143028@nixpkgs.nixlore.dev>
References: <143028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143028#issuecomment-952261060
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 143028` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11

  2 packages failed to build:

- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11)
- linuxKernel.packages.linux_latest_libre.nvidia_x11

  24 packages built:

- bumblebee
- geekbench
- gl-gsync-demo
- gwe
- linuxKernel.packages.linux_4_14.nvidia_x11
- linuxKernel.packages.linux_4_14_hardened.nvidia_x11
- linuxKernel.packages.linux_4_19.nvidia_x11
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11
- linuxKernel.packages.linux_4_4.nvidia_x11
- linuxKernel.packages.linux_4_9.nvidia_x11
- linuxKernel.packages.linux_5_10.nvidia_x11
- linuxKernel.packages.linux_5_14.nvidia_x11
- linuxKernel.packages.linux_5_14_hardened.nvidia_x11
- linuxKernel.packages.linux_5_4.nvidia_x11
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11
- linuxKernel.packages.linux_libre.nvidia_x11
- linuxKernel.packages.linux_lqx.nvidia_x11
- linuxKernel.packages.linux_xanmod.nvidia_x11
- linuxKernel.packages.linux_zen.nvidia_x11
- mangohud
- nvfancontrol
- primus
- psensor
- xpraWithNvenc
