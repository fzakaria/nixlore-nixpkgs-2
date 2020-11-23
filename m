From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vendor-reset: init at unstable-2021-02-16
Date: Mon, 23 Nov 2020 07:32:04 +0000
Message-ID: <103816.c731980776@nixpkgs.nixlore.dev>
In-Reply-To: <103816@nixpkgs.nixlore.dev>
References: <103816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103816#issuecomment-731980776
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 103816` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.vendor-reset
- linuxPackages_hardkernel_latest.vendor-reset

  12 packages failed to build:

- linuxPackages_4_14.vendor-reset
- linuxPackages_4_19.vendor-reset
- linuxPackages_4_4.vendor-reset
- linuxPackages_4_9.vendor-reset
- linuxPackages_5_8.vendor-reset
- linuxPackages_5_9.vendor-reset (linuxPackages_latest.vendor-reset)
- linuxPackages_latest-libre.vendor-reset
- linuxPackages_latest_hardened.vendor-reset
- linuxPackages_latest_xen_dom0.vendor-reset
- linuxPackages_latest_xen_dom0_hardened.vendor-reset
- linuxPackages_testing_bcachefs.vendor-reset
- linuxPackages_zen.vendor-reset

  5 packages built:

- linuxPackages-libre.vendor-reset
- linuxPackages.vendor-reset (linuxPackages_5_4.vendor-reset)
- linuxPackages_hardened.vendor-reset
- linuxPackages_xen_dom0.vendor-reset
- linuxPackages_xen_dom0_hardened.vendor-reset
