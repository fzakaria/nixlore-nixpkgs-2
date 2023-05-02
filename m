From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ax99100: fix build with Linux >= 6.2
Date: Tue, 02 May 2023 12:40:50 +0000
Message-ID: <228538.c1531408589@nixpkgs.nixlore.dev>
In-Reply-To: <228538@nixpkgs.nixlore.dev>
References: <228538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228538#issuecomment-1531408589
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 228538` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- linuxKernel.packages.linux_6_2.ax99100
- linuxPackages_latest.ax99100 (linuxKernel.packages.linux_6_3.ax99100)
- linuxPackages_latest-libre.ax99100 (linuxKernel.packages.linux_latest_libre.ax99100)
- linuxPackages_lqx.ax99100 (linuxKernel.packages.linux_lqx.ax99100)
- linuxPackages_xanmod_latest.ax99100 (linuxKernel.packages.linux_xanmod_latest.ax99100 ,linuxPackages_xanmod_stable.ax99100)
- linuxPackages_zen.ax99100 (linuxKernel.packages.linux_zen.ax99100)
