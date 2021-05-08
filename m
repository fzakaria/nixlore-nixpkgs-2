From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptodev: 1.11 -> 1.12
Date: Sat, 08 May 2021 17:05:14 +0000
Message-ID: <122182.r655007524@nixpkgs.nixlore.dev>
In-Reply-To: <122182@nixpkgs.nixlore.dev>
References: <122182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122182#pullrequestreview-655007524
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 122182 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  4 packages marked as broken and skipped:

- linuxPackages-libre.cryptodev
- linuxPackages_hardkernel_4_14.cryptodev
- linuxPackages_hardkernel_latest.cryptodev
- linuxPackages_latest-libre.cryptodev    13 packages built:

- cryptodev (linuxPackages_4_9.cryptodev)
- linuxPackages.cryptodev (linuxPackages_5_10.cryptodev)
- linuxPackages_4_14.cryptodev
- linuxPackages_4_19.cryptodev
- linuxPackages_4_4.cryptodev
- linuxPackages_5_11.cryptodev (linuxPackages_latest.cryptodev)
- linuxPackages_5_4.cryptodev
- linuxPackages_hardened.cryptodev
- linuxPackages_latest_hardened.cryptodev
- linuxPackages_lqx.cryptodev
- linuxPackages_testing_bcachefs.cryptodev
- linuxPackages_xanmod.cryptodev
- linuxPackages_zen.cryptodev

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
