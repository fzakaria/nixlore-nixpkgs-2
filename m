From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: 2021-04-01 -> 2021-06-11, fix 5.13 build
Date: Mon, 05 Jul 2021 21:29:16 +0000
Message-ID: <128790.c874337958@nixpkgs.nixlore.dev>
In-Reply-To: <128790@nixpkgs.nixlore.dev>
References: <128790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128790#issuecomment-874337958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 128790` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- linuxPackages-libre.evdi
- linuxPackages_4_14.evdi
- linuxPackages_4_4.evdi
- linuxPackages_4_9.evdi
- linuxPackages_latest-libre.evdi

  10 packages failed to build and are new build failures:

- displaylink: log was empty
- linuxPackages.evdi: log was empty
- linuxPackages_4_19.evdi: log was empty
- linuxPackages_5_12.evdi: log was empty
- linuxPackages_5_4.evdi: log was empty
- linuxPackages_hardened.evdi: log was empty
- linuxPackages_latest_hardened.evdi: log was empty
- linuxPackages_lqx.evdi: log was empty
- linuxPackages_testing_bcachefs.evdi: log was empty
- linuxPackages_zen.evdi: log was empty

2 packages built:

- linuxPackages_5_13.evdi
- linuxPackages_xanmod.evdi
