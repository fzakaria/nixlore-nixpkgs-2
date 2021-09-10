From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bbswitch: use kernel's make flags
Date: Fri, 10 Sep 2021 21:57:34 +0000
Message-ID: <137322.c917237552@nixpkgs.nixlore.dev>
In-Reply-To: <137322@nixpkgs.nixlore.dev>
References: <137322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137322#issuecomment-917237552
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137322` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages-libre.bbswitch
- linuxPackages_latest-libre.bbswitch

  2 packages failed to build:

- linuxPackages_hardened.bbswitch (linuxPackages_5_10_hardened.bbswitch)
- linuxPackages_5_13_hardened.bbswitch

  15 packages built:

- linuxPackages.bbswitch
- linuxPackages_4_14.bbswitch
- linuxPackages_4_14_hardened.bbswitch
- linuxPackages_4_19.bbswitch
- linuxPackages_4_19_hardened.bbswitch
- linuxPackages_4_4.bbswitch
- linuxPackages_4_9.bbswitch
- linuxPackages_5_13.bbswitch
- linuxPackages_5_14.bbswitch
- linuxPackages_5_4.bbswitch
- linuxPackages_5_4_hardened.bbswitch
- linuxPackages_lqx.bbswitch
- linuxPackages_testing_bcachefs.bbswitch
- linuxPackages_xanmod.bbswitch
- linuxPackages_zen.bbswitch
