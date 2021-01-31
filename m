From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vendor-reset: init at unstable-2021-02-16
Date: Sun, 31 Jan 2021 08:37:17 +0000
Message-ID: <103816.c770347219@nixpkgs.nixlore.dev>
In-Reply-To: <103816@nixpkgs.nixlore.dev>
References: <103816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103816#issuecomment-770347219
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 103816` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- linuxPackages-libre.vendor-reset

  13 packages built:

- linuxPackages.vendor-reset (linuxPackages_5_4.vendor-reset)
- linuxPackages_4_19.vendor-reset
- linuxPackages_5_10.vendor-reset (linuxPackages_latest.vendor-reset)
- linuxPackages_hardened.vendor-reset
- linuxPackages_latest-libre.vendor-reset
- linuxPackages_latest_hardened.vendor-reset
- linuxPackages_latest_xen_dom0.vendor-reset
- linuxPackages_latest_xen_dom0_hardened.vendor-reset
- linuxPackages_lqx.vendor-reset
- linuxPackages_testing_bcachefs.vendor-reset
- linuxPackages_xen_dom0.vendor-reset
- linuxPackages_xen_dom0_hardened.vendor-reset
- linuxPackages_zen.vendor-reset
