From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia.x11: 460.32.03 -> 460.39
Date: Thu, 28 Jan 2021 10:28:50 +0000
Message-ID: <110954.c768956226@nixpkgs.nixlore.dev>
In-Reply-To: <110954@nixpkgs.nixlore.dev>
References: <110954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110954#issuecomment-768956226
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 110954` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11

  1 package failed to build:

- linuxPackages-libre.nvidia_x11

  29 packages built:

- bumblebee
- geekbench
- linuxPackages.nvidia_x11 (linuxPackages_5_4.nvidia_x11)
- linuxPackages_4_14.nvidia_x11
- linuxPackages_4_19.nvidia_x11
- linuxPackages_4_4.nvidia_x11
- linuxPackages_4_9.nvidia_x11
- linuxPackages_5_10.nvidia_x11 (linuxPackages_latest.nvidia_x11)
- linuxPackages_hardened.nvidia_x11
- linuxPackages_latest-libre.nvidia_x11
- linuxPackages_latest_hardened.nvidia_x11
- linuxPackages_latest_xen_dom0.nvidia_x11
- linuxPackages_latest_xen_dom0_hardened.nvidia_x11
- linuxPackages_lqx.nvidia_x11
- linuxPackages_testing_bcachefs.nvidia_x11
- linuxPackages_xen_dom0.nvidia_x11
- linuxPackages_xen_dom0_hardened.nvidia_x11
- linuxPackages_zen.nvidia_x11
- primus
- psensor
- python37Packages.TheanoWithCuda
- python37Packages.cupy
- python37Packages.pytorch-bin
- python38Packages.TheanoWithCuda
- python38Packages.cupy
- python38Packages.pytorch-bin
- python39Packages.TheanoWithCuda
- python39Packages.cupy
- python39Packages.pytorch-bin
