From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenpower: 0.1.10 -> 0.1.12
Date: Fri, 03 Jul 2020 16:00:44 +0000
Message-ID: <90519.r442491922@nixpkgs.nixlore.dev>
In-Reply-To: <90519@nixpkgs.nixlore.dev>
References: <90519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90519#pullrequestreview-442491922
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 91574` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:
- linuxPackages_hardkernel_4_14.zenpower

- linuxPackages_hardkernel_latest.zenpower

  2 packages failed to build:
- linuxPackages_4_4.zenpower

- linuxPackages_4_9.zenpower

  14 packages built:
- linuxPackages-libre.zenpower

- linuxPackages.zenpower (linuxPackages_5_4.zenpower)

- linuxPackages_4_14.zenpower

- linuxPackages_4_19.zenpower

- linuxPackages_5_6.zenpower

- linuxPackages_5_7.zenpower (linuxPackages_latest.zenpower)

- linuxPackages_hardened.zenpower

- linuxPackages_latest-libre.zenpower

- linuxPackages_latest_hardened.zenpower

- linuxPackages_latest_xen_dom0.zenpower

- linuxPackages_latest_xen_dom0_hardened.zenpower

- linuxPackages_testing_bcachefs.zenpower

- linuxPackages_xen_dom0.zenpower

- linuxPackages_xen_dom0_hardened.zenpower

Same successes/failures as in previous PRs.

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
