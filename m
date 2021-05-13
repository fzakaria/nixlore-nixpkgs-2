From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.anbox: 2019-11-15 -> 2020-06-14, mark broken for kernels not supported
Date: Thu, 13 May 2021 18:23:11 +0000
Message-ID: <122410.r659178181@nixpkgs.nixlore.dev>
In-Reply-To: <122410@nixpkgs.nixlore.dev>
References: <122410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122410#pullrequestreview-659178181
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 122410 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  14 packages marked as broken and skipped:

- linuxPackages-libre.anbox
- linuxPackages.anbox
- linuxPackages_5_10.anbox
- linuxPackages_5_11.anbox
- linuxPackages_hardened.anbox
- linuxPackages_hardkernel_4_14.anbox
- linuxPackages_hardkernel_latest.anbox
- linuxPackages_latest-libre.anbox
- linuxPackages_latest.anbox
- linuxPackages_latest_hardened.anbox
- linuxPackages_lqx.anbox
- linuxPackages_testing_bcachefs.anbox
- linuxPackages_xanmod.anbox
- linuxPackages_zen.anbox    5 packages built:

- linuxPackages_4_14.anbox
- linuxPackages_4_19.anbox
- linuxPackages_4_4.anbox
- linuxPackages_4_9.anbox
- linuxPackages_5_4.anbox

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
