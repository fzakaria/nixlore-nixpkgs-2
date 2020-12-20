From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.evdi: apply patch for kernel >= 5.9
Date: Sun, 20 Dec 2020 22:40:55 +0000
Message-ID: <107277.c748681275@nixpkgs.nixlore.dev>
In-Reply-To: <107277@nixpkgs.nixlore.dev>
References: <107277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107277#issuecomment-748681275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107277` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages_4_14.evdi
- linuxPackages_4_19.evdi
- linuxPackages_4_4.evdi
- linuxPackages_4_9.evdi
- linuxPackages_hardkernel_4_14.evdi
- linuxPackages_hardkernel_latest.evdi

  1 package failed to build:

- displaylink

  13 packages built:

- linuxPackages-libre.evdi
- linuxPackages.evdi (linuxPackages_5_4.evdi)
- linuxPackages_5_8.evdi
- linuxPackages_5_9.evdi (linuxPackages_latest.evdi)
- linuxPackages_hardened.evdi
- linuxPackages_latest-libre.evdi
- linuxPackages_latest_hardened.evdi
- linuxPackages_latest_xen_dom0.evdi
- linuxPackages_latest_xen_dom0_hardened.evdi
- linuxPackages_testing_bcachefs.evdi
- linuxPackages_xen_dom0.evdi
- linuxPackages_xen_dom0_hardened.evdi
- linuxPackages_zen.evdi
