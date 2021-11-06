From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821cu: 2021-05-19 -> 2021-10-21
Date: Sat, 06 Nov 2021 18:59:16 +0000
Message-ID: <144862.r799468585@nixpkgs.nixlore.dev>
In-Reply-To: <144862@nixpkgs.nixlore.dev>
References: <144862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144862#pullrequestreview-799468585
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/144862

1 package marked as broken and skipped:
linuxKernel.packages.linux_testing_bcachefs.rtl8821cu

1 package failed to build:
linuxKernel.packages.linux_hardened.rtl8821cu

17 packages built:
linuxKernel.packages.linux_4_14.rtl8821cu linuxKernel.packages.linux_4_14_hardened.rtl8821cu linuxKernel.packages.linux_4_19.rtl8821cu linuxKernel.packages.linux_4_19_hardened.rtl8821cu linuxKernel.packages.linux_4_4.rtl8821cu linuxKernel.packages.linux_4_9.rtl8821cu linuxKernel.packages.linux_5_10.rtl8821cu linuxKernel.packages.linux_5_14.rtl8821cu linuxKernel.packages.linux_5_14_hardened.rtl8821cu linuxKernel.packages.linux_5_15.rtl8821cu linuxKernel.packages.linux_5_4.rtl8821cu linuxKernel.packages.linux_5_4_hardened.rtl8821cu linuxKernel.packages.linux_latest_libre.rtl8821cu linuxKernel.packages.linux_libre.rtl8821cu linuxKernel.packages.linux_lqx.rtl8821cu linuxKernel.packages.linux_xanmod.rtl8821cu linuxKernel.packages.linux_zen.rtl8821cu
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
