From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Kernel updates for 2023-06-06
Date: Wed, 07 Jun 2023 16:26:06 +0000
Message-ID: <236296.c1581161381@nixpkgs.nixlore.dev>
In-Reply-To: <236296@nixpkgs.nixlore.dev>
References: <236296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236296#issuecomment-1581161381
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 236296` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxKernel.kernels.linux_4_14_hardened
- linuxKernel.kernels.linux_4_14_hardened.dev
- linuxKernel.kernels.linux_4_19_hardened
- linuxKernel.kernels.linux_4_19_hardened.dev
- linuxKernel.kernels.linux_5_4_hardened
- linuxKernel.kernels.linux_5_4_hardened.dev

  2 packages failed to build:

- linuxKernel.kernels.linux_rt_5_10
- linuxKernel.kernels.linux_rt_5_10.dev

  20 packages built:

- linuxKernel.kernels.linux_5_10
- linuxKernel.kernels.linux_5_10.dev
- linuxKernel.kernels.linux_5_10_hardened
- linuxKernel.kernels.linux_5_10_hardened.dev
- linuxKernel.kernels.linux_5_15
- linuxKernel.kernels.linux_5_15.dev
- linuxKernel.kernels.linux_5_15_hardened
- linuxKernel.kernels.linux_5_15_hardened.dev
- linuxKernel.kernels.linux_5_4
- linuxKernel.kernels.linux_5_4.dev
- linuxKernel.kernels.linux_6_1
- linuxKernel.kernels.linux_6_1.dev
- linuxKernel.kernels.linux_hardened (linuxKernel.kernels.linux_6_1_hardened)
- linuxKernel.kernels.linux_hardened.dev (linuxKernel.kernels.linux_6_1_hardened.dev)
- linuxKernel.kernels.linux_6_3
- linuxKernel.kernels.linux_6_3.dev
- linuxKernel.kernels.linux_latest_libre
- linuxKernel.kernels.linux_latest_libre.dev
- linuxKernel.kernels.linux_libre
- linuxKernel.kernels.linux_libre.dev
