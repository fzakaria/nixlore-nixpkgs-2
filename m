From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: B3 -> B4
Date: Sun, 18 Jul 2021 12:17:19 +0000
Message-ID: <130512.c882047854@nixpkgs.nixlore.dev>
In-Reply-To: <130512@nixpkgs.nixlore.dev>
References: <130512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130512#issuecomment-882047854
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130512` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.kvmfr
- linuxPackages_hardkernel_4_14.kvmfr
- linuxPackages_hardkernel_latest.kvmfr
- linuxPackages_latest-libre.kvmfr

  4 packages failed to build:

- linuxPackages_4_14.kvmfr
- linuxPackages_4_19.kvmfr
- linuxPackages_4_4.kvmfr
- linuxPackages_4_9.kvmfr

  12 packages built:

- linuxPackages.kvmfr (linuxPackages_5_10.kvmfr)
- linuxPackages_5_12.kvmfr
- linuxPackages_5_13.kvmfr (linuxPackages_latest.kvmfr)
- linuxPackages_5_4.kvmfr
- linuxPackages_hardened.kvmfr
- linuxPackages_latest_hardened.kvmfr
- linuxPackages_lqx.kvmfr
- linuxPackages_testing_bcachefs.kvmfr
- linuxPackages_xanmod.kvmfr
- linuxPackages_zen.kvmfr
- looking-glass-client
- obs-studio-plugins.looking-glass-obs
