From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer: 3.0.0 -> 3.0.1, mark broken for kernels < 4.19
Date: Sun, 09 May 2021 06:12:29 +0000
Message-ID: <122305.c835704437@nixpkgs.nixlore.dev>
In-Reply-To: <122305@nixpkgs.nixlore.dev>
References: <122305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122305#issuecomment-835704437
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122305` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxPackages-libre.openrazer
- linuxPackages_4_14.openrazer
- linuxPackages_4_4.openrazer
- linuxPackages_4_9.openrazer
- linuxPackages_latest-libre.openrazer

  14 packages built:

- linuxPackages.openrazer
- linuxPackages_4_19.openrazer
- linuxPackages_5_11.openrazer
- linuxPackages_5_4.openrazer
- linuxPackages_hardened.openrazer
- linuxPackages_latest_hardened.openrazer
- linuxPackages_lqx.openrazer
- linuxPackages_testing_bcachefs.openrazer
- linuxPackages_xanmod.openrazer
- linuxPackages_zen.openrazer
- openrazer-daemon (python38Packages.openrazer-daemon)
- python38Packages.openrazer
- python39Packages.openrazer
- python39Packages.openrazer-daemon
