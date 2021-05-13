From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8192eu: 20200620 -> 20210403, mark as broken for aarch64
Date: Thu, 13 May 2021 18:57:13 +0000
Message-ID: <122303.r659207285@nixpkgs.nixlore.dev>
In-Reply-To: <122303@nixpkgs.nixlore.dev>
References: <122303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122303#pullrequestreview-659207285
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 122303 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  4 packages marked as broken and skipped:

- linuxPackages-libre.rtl8192eu
- linuxPackages_hardkernel_4_14.rtl8192eu
- linuxPackages_hardkernel_latest.rtl8192eu
- linuxPackages_latest-libre.rtl8192eu    13 packages built:

- linuxPackages.rtl8192eu (linuxPackages_5_10.rtl8192eu)
- linuxPackages_4_14.rtl8192eu
- linuxPackages_4_19.rtl8192eu
- linuxPackages_4_4.rtl8192eu
- linuxPackages_4_9.rtl8192eu
- linuxPackages_5_11.rtl8192eu (linuxPackages_latest.rtl8192eu)
- linuxPackages_5_4.rtl8192eu
- linuxPackages_hardened.rtl8192eu
- linuxPackages_latest_hardened.rtl8192eu
- linuxPackages_lqx.rtl8192eu
- linuxPackages_testing_bcachefs.rtl8192eu
- linuxPackages_xanmod.rtl8192eu
- linuxPackages_zen.rtl8192eu

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
