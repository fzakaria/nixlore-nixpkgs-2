From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scrapy: 2.2.1 -> 2.3.0
Date: Fri, 07 Aug 2020 06:03:42 +0000
Message-ID: <94697.r463054269@nixpkgs.nixlore.dev>
In-Reply-To: <94697@nixpkgs.nixlore.dev>
References: <94697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94697#pullrequestreview-463054269
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 94697 [1](https://github.com/Mic92/nixpkgs-review)  57 packages marked as broken and skipped:
- clang-sierraHack-stdenv  - crossLibcStdenv  - glibcCross  - linuxPackages-libre.sch_cake  - linuxPackages.sch_cake  - linuxPackages_4_4.evdi  - linuxPackages_4_4.sysdig  - linuxPackages_4_4.zenpower  - linuxPackages_4_9.sysdig  - linuxPackages_4_9.zenpower  - linuxPackages_5_7.sch_cake  - linuxPackages_5_8.sch_cake  - linuxPackages_hardened.sch_cake  - linuxPackages_hardkernel_4_14.bcc  - linuxPackages_hardkernel_4_14.can-isotp  - linuxPackages_hardkernel_4_14.chipsec  - linuxPackages_hardkernel_4_14.digimend  - linuxPackages_hardkernel_4_14.evdi  - linuxPackages_hardkernel_4_14.mba6x_bl  - linuxPackages_hardkernel_4_14.nvidia_x11  - linuxPackages_hardkernel_4_14.nvidia_x11_legacy390  - linuxPackages_hardkernel_4_14.nvidiabl  - linuxPackages_hardkernel_4_14.prl-tools  - linuxPackages_hardkernel_4_14.r8125  - linuxPackages_hardkernel_4_14.r8168  - linuxPackages_hardkernel_4_14.rtl8814au  - linuxPackages_hardkernel_4_14.rtl8821au  - linuxPackages_hardkernel_4_14.rtl88xxau-aircrack  - linuxPackages_hardkernel_4_14.rtlwifi_new  - linuxPackages_hardkernel_4_14.sch_cake  - linuxPackages_hardkernel_4_14.sysdig  - linuxPackages_hardkernel_4_14.v4l2loopback  - linuxPackages_hardkernel_4_14.vhba  - linuxPackages_hardkernel_4_14.virtualbox  - linuxPackages_hardkernel_4_14.wireguard  - linuxPackages_hardkernel_4_14.xpadneo  - linuxPackages_hardkernel_4_14.zenpower  - linuxPackages_testing_bcachefs.sch_cake  - linuxPackages_xen_dom0.sch_cake  - linuxPackages_xen_dom0_hardened.sch_cake  - newlibCross  - ocamlPackages.stog  - octave-jit  - php72Packages.phpmd  - php73Extensions.pcs  - php73Extensions.zmq  - php73Packages.phpmd  - php74Extensions.pcs  - php74Extensions.zmq  - python27Packages.flitBuildHook  - python37Packages.nixpart  - python37Packages.pyblock  - python38Packages.libselinux  - python38Packages.nixpart  - python38Packages.pyblock  - steam-run-native  - xpdf  8 packages failed to build:
- python37Packages.scrapy  - python37Packages.scrapy-deltafetch  - python37Packages.scrapy-fake-useragent  - python37Packages.scrapy-splash  - python38Packages.scrapy  - python38Packages.scrapy-deltafetch  - python38Packages.scrapy-fake-useragent  - python38Packages.scrapy-splash  2 packages built:
- python37Packages.itemloaders  - python38Packages.itemloaders

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
