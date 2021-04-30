From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: 460.27.04 -> 465.27
Date: Fri, 30 Apr 2021 12:51:58 +0000
Message-ID: <121166.r649182753@nixpkgs.nixlore.dev>
In-Reply-To: <121166@nixpkgs.nixlore.dev>
References: <121166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121166#pullrequestreview-649182753
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of `nixpkgs-review pr 121166` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages-libre.nvidia_x11_beta
- linuxPackages_latest-libre.nvidia_x11_beta

  13 packages built:

- linuxPackages.nvidia_x11_beta
- linuxPackages_4_14.nvidia_x11_beta
- linuxPackages_4_19.nvidia_x11_beta
- linuxPackages_4_4.nvidia_x11_beta
- linuxPackages_4_9.nvidia_x11_beta
- linuxPackages_5_11.nvidia_x11_beta
- linuxPackages_5_4.nvidia_x11_beta
- linuxPackages_hardened.nvidia_x11_beta
- linuxPackages_latest_hardened.nvidia_x11_beta
- linuxPackages_lqx.nvidia_x11_beta
- linuxPackages_testing_bcachefs.nvidia_x11_beta
- linuxPackages_xanmod.nvidia_x11_beta
- linuxPackages_zen.nvidia_x11_beta

Will merge when ofborg is also happy.

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
