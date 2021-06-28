From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] mwprocapture: 1.2.4177 -> 1.3.0.4236
Date: Mon, 28 Jun 2021 15:37:51 +0000
Message-ID: <125873.r694108113@nixpkgs.nixlore.dev>
In-Reply-To: <125873@nixpkgs.nixlore.dev>
References: <125873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125873#pullrequestreview-694108113
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 125873 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  5 packages marked as broken and skipped:

- linuxPackages-libre.mwprocapture
- linuxPackages_5_11.mwprocapture
- linuxPackages_hardkernel_4_14.mwprocapture
- linuxPackages_hardkernel_latest.mwprocapture
- linuxPackages_latest-libre.mwprocapture    13 packages built:

- linuxPackages.mwprocapture (linuxPackages_5_10.mwprocapture)
- linuxPackages_4_14.mwprocapture
- linuxPackages_4_19.mwprocapture
- linuxPackages_4_4.mwprocapture
- linuxPackages_4_9.mwprocapture
- linuxPackages_5_12.mwprocapture (linuxPackages_latest.mwprocapture)
- linuxPackages_5_4.mwprocapture
- linuxPackages_hardened.mwprocapture
- linuxPackages_latest_hardened.mwprocapture
- linuxPackages_lqx.mwprocapture
- linuxPackages_testing_bcachefs.mwprocapture
- linuxPackages_xanmod.mwprocapture
- linuxPackages_zen.mwprocapture

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
