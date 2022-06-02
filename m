From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/new-lg4ff: fix kernel selection
Date: Thu, 02 Jun 2022 07:30:52 +0000
Message-ID: <175895.c1144541034@nixpkgs.nixlore.dev>
In-Reply-To: <175895@nixpkgs.nixlore.dev>
References: <175895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175895#issuecomment-1144541034
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 175895` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  1 package failed to build:

- linuxKernel.packages.linux_zen.new-lg4ff

  20 packages built:

- linuxKernel.packages.linux_4_14.new-lg4ff
- linuxKernel.packages.linux_4_14_hardened.new-lg4ff
- linuxKernel.packages.linux_4_19.new-lg4ff
- linuxKernel.packages.linux_4_19_hardened.new-lg4ff
- linuxKernel.packages.linux_4_9.new-lg4ff
- linuxKernel.packages.linux_5_10.new-lg4ff
- linuxKernel.packages.linux_5_10_hardened.new-lg4ff
- linuxKernel.packages.linux_5_15.new-lg4ff
- linuxKernel.packages.linux_hardened.new-lg4ff (linuxKernel.packages.linux_5_15_hardened.new-lg4ff)
- linuxKernel.packages.linux_5_17.new-lg4ff
- linuxKernel.packages.linux_5_17_hardened.new-lg4ff
- linuxKernel.packages.linux_5_18.new-lg4ff
- linuxKernel.packages.linux_5_4.new-lg4ff
- linuxKernel.packages.linux_5_4_hardened.new-lg4ff
- linuxKernel.packages.linux_latest_libre.new-lg4ff
- linuxKernel.packages.linux_libre.new-lg4ff
- linuxKernel.packages.linux_lqx.new-lg4ff
- linuxKernel.packages.linux_testing_bcachefs.new-lg4ff
- linuxKernel.packages.linux_xanmod.new-lg4ff
- linuxKernel.packages.linux_xanmod_latest.new-lg4ff
