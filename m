From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] v4l2loopback: unstable-2021-07-13 -> unstable-2022-08-05
Date: Tue, 01 Nov 2022 11:30:30 +0000
Message-ID: <198921.c1298385088@nixpkgs.nixlore.dev>
In-Reply-To: <198921@nixpkgs.nixlore.dev>
References: <198921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198921#issuecomment-1298385088
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 198921` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- linuxKernel.packages.linux_testing_bcachefs.v4l2loopback

  1 package failed to build:

- linuxKernel.packages.linux_latest_libre.v4l2loopback

  19 packages built:

- linuxKernel.packages.linux_4_14.v4l2loopback
- linuxKernel.packages.linux_4_14_hardened.v4l2loopback
- linuxKernel.packages.linux_4_19.v4l2loopback
- linuxKernel.packages.linux_4_19_hardened.v4l2loopback
- linuxKernel.packages.linux_4_9.v4l2loopback
- linuxKernel.packages.linux_5_10.v4l2loopback
- linuxKernel.packages.linux_5_10_hardened.v4l2loopback
- linuxKernel.packages.linux_5_15.v4l2loopback
- linuxKernel.packages.linux_hardened.v4l2loopback (linuxKernel.packages.linux_5_15_hardened.v4l2loopback)
- linuxKernel.packages.linux_5_19.v4l2loopback
- linuxKernel.packages.linux_5_19_hardened.v4l2loopback
- linuxKernel.packages.linux_5_4.v4l2loopback
- linuxKernel.packages.linux_6_0.v4l2loopback
- linuxKernel.packages.linux_libre.v4l2loopback
- linuxKernel.packages.linux_lqx.v4l2loopback
- linuxKernel.packages.linux_xanmod.v4l2loopback
- linuxKernel.packages.linux_xanmod_latest.v4l2loopback
- linuxKernel.packages.linux_xanmod_tt.v4l2loopback
- linuxKernel.packages.linux_zen.v4l2loopback
