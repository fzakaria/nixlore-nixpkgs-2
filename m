From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.vendor-reset: init at 0.0.18
Date: Sun, 27 Dec 2020 23:17:10 +0000
Message-ID: <105280.c751527431@nixpkgs.nixlore.dev>
In-Reply-To: <105280@nixpkgs.nixlore.dev>
References: <105280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105280#issuecomment-751527431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105280` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- linuxPackages_5_8.vendor-reset

  1 package failed to build:

- linuxPackages-libre.vendor-reset

  12 packages built:

- linuxPackages.vendor-reset (linuxPackages_5_4.vendor-reset)
- linuxPackages_5_9.vendor-reset
- linuxPackages_hardened.vendor-reset
- linuxPackages_latest-libre.vendor-reset
- linuxPackages_latest.vendor-reset
- linuxPackages_latest_hardened.vendor-reset
- linuxPackages_latest_xen_dom0.vendor-reset
- linuxPackages_latest_xen_dom0_hardened.vendor-reset
- linuxPackages_testing_bcachefs.vendor-reset
- linuxPackages_xen_dom0.vendor-reset
- linuxPackages_xen_dom0_hardened.vendor-reset
- linuxPackages_zen.vendor-reset

Succeeds on manual build.
