From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] linuxPackages.ax99100: Fix build with Linux 6.4
Date: Fri, 07 Jul 2023 06:38:43 +0000
Message-ID: <241822.c1624830150@nixpkgs.nixlore.dev>
In-Reply-To: <241822@nixpkgs.nixlore.dev>
References: <241822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241822#issuecomment-1624830150
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 241822` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- linuxKernel.packages.linux_6_3.ax99100
- linuxPackages_6_3_hardened.ax99100 (linuxKernel.packages.linux_6_3_hardened.ax99100)
- linuxPackages_latest.ax99100 (linuxKernel.packages.linux_6_4.ax99100)
- linuxPackages_latest-libre.ax99100 (linuxKernel.packages.linux_latest_libre.ax99100)
- linuxPackages_lqx.ax99100 (linuxKernel.packages.linux_lqx.ax99100)
- linuxPackages_xanmod_latest.ax99100 (linuxKernel.packages.linux_xanmod_latest.ax99100 ,linuxPackages_xanmod_stable.ax99100)
- linuxPackages_zen.ax99100 (linuxKernel.packages.linux_zen.ax99100)
