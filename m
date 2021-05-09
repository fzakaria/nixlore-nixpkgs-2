From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klibc: 2.0.8 -> 2.0.9
Date: Sun, 09 May 2021 00:09:36 +0000
Message-ID: <121417.r655029696@nixpkgs.nixlore.dev>
In-Reply-To: <121417@nixpkgs.nixlore.dev>
References: <121417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121417#pullrequestreview-655029696
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 121417 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  4 packages marked as broken and skipped:

- linuxPackages-libre.v86d
- linuxPackages_hardkernel_4_14.v86d
- linuxPackages_hardkernel_latest.v86d
- linuxPackages_latest-libre.v86d    15 packages built:

- klibc
- klibcShrunk
- linuxPackages.v86d (linuxPackages_5_10.v86d)
- linuxPackages_4_14.v86d
- linuxPackages_4_19.v86d
- linuxPackages_4_4.v86d
- linuxPackages_4_9.v86d
- linuxPackages_5_11.v86d (linuxPackages_latest.v86d)
- linuxPackages_5_4.v86d
- linuxPackages_hardened.v86d
- linuxPackages_latest_hardened.v86d
- linuxPackages_lqx.v86d
- linuxPackages_testing_bcachefs.v86d
- linuxPackages_xanmod.v86d
- linuxPackages_zen.v86d

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
