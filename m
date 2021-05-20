From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: switch to more maintained fork
Date: Thu, 20 May 2021 18:50:54 +0000
Message-ID: <123754.r664782221@nixpkgs.nixlore.dev>
In-Reply-To: <123754@nixpkgs.nixlore.dev>
References: <123754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123754#pullrequestreview-664782221
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 123754 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  4 packages marked as broken and skipped:

- linuxPackages-libre.rtl88x2bu
- linuxPackages_hardkernel_4_14.rtl88x2bu
- linuxPackages_hardkernel_latest.rtl88x2bu
- linuxPackages_latest-libre.rtl88x2bu    15 packages built:

- linuxPackages.rtl88x2bu (linuxPackages_5_10.rtl88x2bu)
- linuxPackages_4_14.rtl88x2bu
- linuxPackages_4_19.rtl88x2bu
- linuxPackages_4_4.rtl88x2bu
- linuxPackages_4_9.rtl88x2bu
- linuxPackages_5_11.rtl88x2bu (linuxPackages_latest.rtl88x2bu)
- linuxPackages_5_12.rtl88x2bu
- linuxPackages_5_4.rtl88x2bu
- linuxPackages_hardened.rtl88x2bu
- linuxPackages_latest_hardened.rtl88x2bu
- linuxPackages_lqx.rtl88x2bu
- linuxPackages_testing_bcachefs.rtl88x2bu
- linuxPackages_xanmod.rtl88x2bu
- linuxPackages_zen.rtl88x2bu
- tests.trivial

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
