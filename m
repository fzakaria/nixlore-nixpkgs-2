From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chipsec: 1.6.1 -> 1.8.1
Date: Tue, 18 Jan 2022 15:30:48 +0000
Message-ID: <155468.c1015527231@nixpkgs.nixlore.dev>
In-Reply-To: <155468@nixpkgs.nixlore.dev>
References: <155468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155468#issuecomment-1015527231
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 155468` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- linuxKernel.packages.linux_4_14_hardened.chipsec
- linuxKernel.packages.linux_4_19_hardened.chipsec
- linuxKernel.packages.linux_hardened.chipsec (linuxKernel.packages.linux_5_10_hardened.chipsec)
- linuxKernel.packages.linux_5_15_hardened.chipsec
- linuxKernel.packages.linux_5_4_hardened.chipsec
- linuxKernel.packages.linux_libre.chipsec
- linuxKernel.packages.linux_lqx.chipsec

  13 packages built:

- chipsec
- linuxKernel.packages.linux_4_14.chipsec
- linuxKernel.packages.linux_4_19.chipsec
- linuxKernel.packages.linux_4_4.chipsec
- linuxKernel.packages.linux_4_9.chipsec
- linuxKernel.packages.linux_5_10.chipsec
- linuxKernel.packages.linux_5_15.chipsec
- linuxKernel.packages.linux_5_16.chipsec
- linuxKernel.packages.linux_5_4.chipsec
- linuxKernel.packages.linux_latest_libre.chipsec
- linuxKernel.packages.linux_testing_bcachefs.chipsec
- linuxKernel.packages.linux_xanmod.chipsec
- linuxKernel.packages.linux_zen.chipsec
