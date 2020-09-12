From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatop: 2.0 -> 3.1
Date: Sat, 12 Sep 2020 16:01:25 +0000
Message-ID: <97779.c691509874@nixpkgs.nixlore.dev>
In-Reply-To: <97779@nixpkgs.nixlore.dev>
References: <97779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97779#issuecomment-691509874
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gives for me:
```
2 packages marked as broken and skipped:
linuxPackages_hardkernel_4_14.netatop linuxPackages_hardkernel_latest.netatop

17 packages built:
linuxPackages-libre.netatop linuxPackages.netatop linuxPackages_4_14.netatop linuxPackages_4_19.netatop linuxPackages_4_4.netatop linuxPackages_4_9.netatop linuxPackages_5_7.netatop linuxPackages_5_8.netatop linuxPackages_hardened.netatop linuxPackages_latest-libre.netatop linuxPackages_latest_hardened.netatop linuxPackages_latest_xen_dom0.netatop linuxPackages_latest_xen_dom0_hardened.netatop linuxPackages_testing_bcachefs.netatop linuxPackages_xen_dom0.netatop linuxPackages_xen_dom0_hardened.netatop linuxPackages_zen.netatop

```
can we unmark the broken packages with your PR ?
