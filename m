From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Linux kernel updates 2023-07-05
Date: Thu, 06 Jul 2023 20:56:59 +0000
Message-ID: <241759.c1624299821@nixpkgs.nixlore.dev>
In-Reply-To: <241759@nixpkgs.nixlore.dev>
References: <241759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241759#issuecomment-1624299821
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 241759` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- linuxKernel.kernels.linux_5_15
- linuxKernel.kernels.linux_5_15.dev
- linuxKernel.kernels.linux_5_15_hardened
- linuxKernel.kernels.linux_5_15_hardened.dev
- linuxKernel.kernels.linux_rt_5_4
- linuxKernel.kernels.linux_rt_5_4.dev

  28 packages built:

- linuxKernel.kernels.linux_4_14_hardened
- linuxKernel.kernels.linux_4_14_hardened.dev
- linuxKernel.kernels.linux_4_19_hardened
- linuxKernel.kernels.linux_4_19_hardened.dev
- linuxKernel.kernels.linux_5_10_hardened
- linuxKernel.kernels.linux_5_10_hardened.dev
- linuxKernel.kernels.linux_5_4_hardened
- linuxKernel.kernels.linux_5_4_hardened.dev
- linuxKernel.kernels.linux_6_1
- linuxKernel.kernels.linux_6_1.dev
- linuxKernel.kernels.linux_hardened (linuxKernel.kernels.linux_6_1_hardened)
- linuxKernel.kernels.linux_hardened.dev (linuxKernel.kernels.linux_6_1_hardened.dev)
- linuxKernel.kernels.linux_6_3
- linuxKernel.kernels.linux_6_3.dev
- linuxKernel.kernels.linux_6_3_hardened
- linuxKernel.kernels.linux_6_3_hardened.dev
- linuxKernel.kernels.linux_6_4 (linuxKernel.kernels.linux_testing)
- linuxKernel.kernels.linux_6_4.dev (linuxKernel.kernels.linux_testing.dev)
- linuxKernel.kernels.linux_latest_libre
- linuxKernel.kernels.linux_latest_libre.dev
- linuxKernel.kernels.linux_libre
- linuxKernel.kernels.linux_libre.dev
- linuxKernel.kernels.linux_rt_5_10
- linuxKernel.kernels.linux_rt_5_10.dev
- linuxKernel.kernels.linux_rt_5_15
- linuxKernel.kernels.linux_rt_5_15.dev
- linuxKernel.kernels.linux_testing_bcachefs
- linuxKernel.kernels.linux_testing_bcachefs.dev
