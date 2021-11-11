From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: unlock for 5.15
Date: Thu, 11 Nov 2021 06:55:39 +0000
Message-ID: <145458.c966038727@nixpkgs.nixlore.dev>
In-Reply-To: <145458@nixpkgs.nixlore.dev>
References: <145458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145458#issuecomment-966038727
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
1 package failed to build:
linuxKernel.packages.linux_hardened.zfsUnstable

19 packages built:
linuxKernel.packages.linux_4_14.zfsUnstable linuxKernel.packages.linux_4_14_hardened.zfsUnstable linuxKernel.packages.linux_4_19.zfsUnstable linuxKernel.packages.linux_4_19_hardened.zfsUnstable linuxKernel.packages.linux_4_4.zfsUnstable linuxKernel.packages.linux_4_9.zfsUnstable linuxKernel.packages.linux_5_10.zfsUnstable linuxKernel.packages.linux_5_14.zfsUnstable linuxKernel.packages.linux_5_14_hardened.zfsUnstable linuxKernel.packages.linux_5_15.zfsUnstable linuxKernel.packages.linux_5_4.zfsUnstable linuxKernel.packages.linux_5_4_hardened.zfsUnstable linuxKernel.packages.linux_latest_libre.zfsUnstable linuxKernel.packages.linux_libre.zfsUnstable linuxKernel.packages.linux_lqx.zfsUnstable linuxKernel.packages.linux_testing_bcachefs.zfsUnstable linuxKernel.packages.linux_xanmod.zfsUnstable linuxKernel.packages.linux_zen.zfsUnstable zfsUnstable

```
