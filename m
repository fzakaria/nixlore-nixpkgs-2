From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 6.1.22 -> 6.1.26
Date: Mon, 02 Aug 2021 07:54:50 +0000
Message-ID: <132223.c890806564@nixpkgs.nixlore.dev>
In-Reply-To: <132223@nixpkgs.nixlore.dev>
References: <132223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132223#issuecomment-890806564
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132223` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxPackages-libre.virtualbox
- linuxPackages-libre.virtualboxGuestAdditions
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_4_14.virtualboxGuestAdditions
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.virtualboxGuestAdditions
- linuxPackages_latest-libre.virtualbox
- linuxPackages_latest-libre.virtualboxGuestAdditions

  18 packages failed to build:

- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_12.virtualbox
- linuxPackages_5_13.virtualbox (linuxPackages_latest.virtualbox)
- linuxPackages_5_4.virtualbox
- linuxPackages_hardened.virtualbox
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_xanmod.virtualbox
- linuxPackages_zen.virtualbox
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack

  15 packages built:

- linuxPackages.virtualboxGuestAdditions (linuxPackages_5_10.virtualboxGuestAdditions)
- linuxPackages_4_14.virtualboxGuestAdditions
- linuxPackages_4_19.virtualboxGuestAdditions
- linuxPackages_4_4.virtualboxGuestAdditions
- linuxPackages_4_9.virtualboxGuestAdditions
- linuxPackages_5_12.virtualboxGuestAdditions
- linuxPackages_5_13.virtualboxGuestAdditions (linuxPackages_latest.virtualboxGuestAdditions)
- linuxPackages_5_4.virtualboxGuestAdditions
- linuxPackages_hardened.virtualboxGuestAdditions
- linuxPackages_latest_hardened.virtualboxGuestAdditions
- linuxPackages_lqx.virtualboxGuestAdditions
- linuxPackages_testing_bcachefs.virtualboxGuestAdditions
- linuxPackages_xanmod.virtualboxGuestAdditions
- linuxPackages_zen.virtualboxGuestAdditions
- virtualboxExtpack
