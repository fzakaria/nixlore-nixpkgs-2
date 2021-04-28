From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] nvidia-x11: 455.38 -> 455.45.01 and stable marked broken with kernel >= 5.11
Date: Wed, 28 Apr 2021 05:37:10 +0000
Message-ID: <120972.c828158316@nixpkgs.nixlore.dev>
In-Reply-To: <120972@nixpkgs.nixlore.dev>
References: <120972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120972#issuecomment-828158316
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120972` at 25458ec1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- linuxPackages_5_11.nvidia_x11
- linuxPackages_5_11.nvidia_x11_beta
- linuxPackages_hardkernel_4_14.nvidia_x11
- linuxPackages_hardkernel_4_14.nvidia_x11_beta
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11_beta
- linuxPackages_latest-libre.nvidia_x11
- linuxPackages_latest-libre.nvidia_x11_beta
- linuxPackages_latest.nvidia_x11
- linuxPackages_latest.nvidia_x11_beta
- ...

  10 packages skipped due to time constraints:

- nvtop
- python27Packages.TheanoWithCuda
- python27Packages.cupy
- python37Packages.TheanoWithCuda
- python37Packages.cupy
- python37Packages.pytorch-bin
- python37Packages.tensorflowWithCuda
- python38Packages.TheanoWithCuda
- python38Packages.cupy
- python38Packages.pytorch-bin

  16 packages built successfully:

- bumblebee
- geekbench
- linuxPackages-libre.nvidia_x11 (linuxPackages-libre.nvidia_x11_beta)
- linuxPackages.nvidia_x11 (linuxPackages.nvidia_x11_beta ,linuxPackages_5_4.nvidia_x11 ,linuxPackages_5_4.nvidia_x11_beta)
- linuxPackages_4_14.nvidia_x11 (linuxPackages_4_14.nvidia_x11_beta)
- linuxPackages_4_19.nvidia_x11 (linuxPackages_4_19.nvidia_x11_beta)
- linuxPackages_4_4.nvidia_x11 (linuxPackages_4_4.nvidia_x11_beta)
- linuxPackages_4_9.nvidia_x11 (linuxPackages_4_9.nvidia_x11_beta)
- linuxPackages_5_10.nvidia_x11 (linuxPackages_5_10.nvidia_x11_beta)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_hardened.nvidia_x11_beta)
- linuxPackages_testing_bcachefs.nvidia_x11 (linuxPackages_testing_bcachefs.nvidia_x11_beta)
- linuxPackages_xen_dom0.nvidia_x11 (linuxPackages_xen_dom0.nvidia_x11_beta)
- linuxPackages_xen_dom0_hardened.nvidia_x11 (linuxPackages_xen_dom0_hardened.nvidia_x11_beta)
- linuxPackages_zen.nvidia_x11 (linuxPackages_zen.nvidia_x11_beta)
- primus
- psensor
