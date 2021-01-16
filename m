From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] virtualbox: 6.1.14 -> 6.1.16
Date: Sat, 16 Jan 2021 17:10:09 +0000
Message-ID: <107421.r569953098@nixpkgs.nixlore.dev>
In-Reply-To: <107421@nixpkgs.nixlore.dev>
References: <107421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107421#pullrequestreview-569953098
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 107421 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  16 packages marked as broken and skipped:

- linuxPackages_5_9.virtualbox
- linuxPackages_5_9.virtualboxGuestAdditions
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_4_14.virtualboxGuestAdditions
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.virtualboxGuestAdditions
- linuxPackages_latest-libre.virtualbox
- linuxPackages_latest-libre.virtualboxGuestAdditions
- linuxPackages_latest.virtualbox
- linuxPackages_latest.virtualboxGuestAdditions
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_latest_hardened.virtualboxGuestAdditions
- linuxPackages_latest_xen_dom0.virtualbox
- linuxPackages_latest_xen_dom0.virtualboxGuestAdditions
- linuxPackages_latest_xen_dom0_hardened.virtualbox
- linuxPackages_latest_xen_dom0_hardened.virtualboxGuestAdditions    29 packages built:

- linuxPackages-libre.virtualbox
- linuxPackages-libre.virtualboxGuestAdditions
- linuxPackages.virtualbox (linuxPackages_5_4.virtualbox)
- linuxPackages.virtualboxGuestAdditions (linuxPackages_5_4.virtualboxGuestAdditions)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_14.virtualboxGuestAdditions
- linuxPackages_4_19.virtualbox
- linuxPackages_4_19.virtualboxGuestAdditions
- linuxPackages_4_4.virtualbox
- linuxPackages_4_4.virtualboxGuestAdditions
- linuxPackages_4_9.virtualbox
- linuxPackages_4_9.virtualboxGuestAdditions
- linuxPackages_5_8.virtualbox
- linuxPackages_5_8.virtualboxGuestAdditions
- linuxPackages_hardened.virtualbox
- linuxPackages_hardened.virtualboxGuestAdditions
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_testing_bcachefs.virtualboxGuestAdditions
- linuxPackages_xen_dom0.virtualbox
- linuxPackages_xen_dom0.virtualboxGuestAdditions
- linuxPackages_xen_dom0_hardened.virtualbox
- linuxPackages_xen_dom0_hardened.virtualboxGuestAdditions
- linuxPackages_zen.virtualbox
- linuxPackages_zen.virtualboxGuestAdditions
- virtualbox
- virtualboxExtpack
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
