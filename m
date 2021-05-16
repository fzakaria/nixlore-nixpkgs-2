From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 6.1.18 -> 6.1.22
Date: Sun, 16 May 2021 23:54:16 +0000
Message-ID: <123156.r660479390@nixpkgs.nixlore.dev>
In-Reply-To: <123156@nixpkgs.nixlore.dev>
References: <123156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123156#pullrequestreview-660479390
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 123156 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  8 packages marked as broken and skipped:

- linuxPackages-libre.virtualbox
- linuxPackages-libre.virtualboxGuestAdditions
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_4_14.virtualboxGuestAdditions
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.virtualboxGuestAdditions
- linuxPackages_latest-libre.virtualbox
- linuxPackages_latest-libre.virtualboxGuestAdditions    33 packages built:

- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages.virtualboxGuestAdditions (linuxPackages_5_10.virtualboxGuestAdditions)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_14.virtualboxGuestAdditions
- linuxPackages_4_19.virtualbox
- linuxPackages_4_19.virtualboxGuestAdditions
- linuxPackages_4_4.virtualbox
- linuxPackages_4_4.virtualboxGuestAdditions
- linuxPackages_4_9.virtualbox
- linuxPackages_4_9.virtualboxGuestAdditions
- linuxPackages_5_11.virtualbox (linuxPackages_latest.virtualbox)
- linuxPackages_5_11.virtualboxGuestAdditions (linuxPackages_latest.virtualboxGuestAdditions)
- linuxPackages_5_12.virtualbox
- linuxPackages_5_12.virtualboxGuestAdditions
- linuxPackages_5_4.virtualbox
- linuxPackages_5_4.virtualboxGuestAdditions
- linuxPackages_hardened.virtualbox
- linuxPackages_hardened.virtualboxGuestAdditions
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_latest_hardened.virtualboxGuestAdditions
- linuxPackages_lqx.virtualbox
- linuxPackages_lqx.virtualboxGuestAdditions
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_testing_bcachefs.virtualboxGuestAdditions
- linuxPackages_xanmod.virtualbox
- linuxPackages_xanmod.virtualboxGuestAdditions
- linuxPackages_zen.virtualbox
- linuxPackages_zen.virtualboxGuestAdditions
- virtualbox
- virtualboxExtpack
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
