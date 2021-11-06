From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8814au: 2021-05-18 -> 2021-10-25
Date: Sat, 06 Nov 2021 18:58:23 +0000
Message-ID: <144864.r799468533@nixpkgs.nixlore.dev>
In-Reply-To: <144864@nixpkgs.nixlore.dev>
References: <144864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144864#pullrequestreview-799468533
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

hardened fixes are in staging-next

```
https://github.com/NixOS/nixpkgs/pull/144864

1 package marked as broken and skipped:
linuxKernel.packages.linux_testing_bcachefs.rtl8814au

1 package failed to build:
linuxKernel.packages.linux_hardened.rtl8814au

17 packages built:
linuxKernel.packages.linux_4_14.rtl8814au linuxKernel.packages.linux_4_14_hardened.rtl8814au linuxKernel.packages.linux_4_19.rtl8814au linuxKernel.packages.linux_4_19_hardened.rtl8814au linuxKernel.packages.linux_4_4.rtl8814au linuxKernel.packages.linux_4_9.rtl8814au linuxKernel.packages.linux_5_10.rtl8814au linuxKernel.packages.linux_5_14.rtl8814au linuxKernel.packages.linux_5_14_hardened.rtl8814au linuxKernel.packages.linux_5_15.rtl8814au linuxKernel.packages.linux_5_4.rtl8814au linuxKernel.packages.linux_5_4_hardened.rtl8814au linuxKernel.packages.linux_latest_libre.rtl8814au linuxKernel.packages.linux_libre.rtl8814au linuxKernel.packages.linux_lqx.rtl8814au linuxKernel.packages.linux_xanmod.rtl8814au linuxKernel.packages.linux_zen.rtl8814au
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
