From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbb: 2019_U9 -> 2021.1.1
Date: Fri, 15 Jan 2021 15:42:32 +0000
Message-ID: <109113.c761016545@nixpkgs.nixlore.dev>
In-Reply-To: <109113@nixpkgs.nixlore.dev>
References: <109113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109113#issuecomment-761016545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109113` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- hhvm
- linuxPackages_4_4.sysdig
- linuxPackages_4_9.sysdig
- linuxPackages_hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.sysdig

  47 packages failed to build and are new build failures:

- anki-bin: log was empty
- appimage-run: log was empty
- blender: log was empty
- cloudcompare: log https://termbin.com/wzsb <https://termbin.com/wzsb>
- cq-editor: log was empty
- deltachat-electron: log was empty
- devdocs-desktop: log was empty
- electronplayer: log was empty
- embree2: log https://termbin.com/onr8 <https://termbin.com/onr8>
- horizon-eda: log was empty
- ikos: log https://termbin.com/enbf <https://termbin.com/enbf>
- inkcut: log was empty
- inkscape-extensions.inkcut: log was empty
- irccloud: log was empty
- keeweb: log was empty
- ledger-live-desktop: log was empty
- lens: log was empty
- linuxPackages-libre.sysdig: log was empty
- lunar-client: log was empty
- luxcorerender: log was empty
- mirtk: log https://termbin.com/lhds <https://termbin.com/lhds>
- molotov: log was empty
- nuclear: log was empty
- openvdb: log https://termbin.com/tpcr <https://termbin.com/tpcr>
- openxray: log https://termbin.com/luy6 <https://termbin.com/luy6>
- osrm-backend: log https://termbin.com/qi41 <https://termbin.com/qi41>
- p3x-onenote: log was empty
- paraview: log https://termbin.com/anwv <https://termbin.com/anwv>
- prusa-slicer: log was empty
- python37Packages.cadquery: log was empty
- python37Packages.enamlx: log was empty
- python37Packages.pythonocc-core: log was empty
- python38Packages.enamlx: log was empty
- python38Packages.pythonocc-core: log was empty
- python39Packages.enamlx: log was empty
- python39Packages.pythonocc-core: log was empty
- radicle-upstream: log was empty
- runwayml: log was empty
- ssb-patchwork: log was empty
- standardnotes: log was empty
- steam-run-native: log was empty
- super-slicer: log was empty
- timeular: log was empty
- tracy: log https://termbin.com/ztxp <https://termbin.com/ztxp>
- unityhub: log was empty
- wootility: log was empty
- zulip: log was empty

37 packages built:

- Sylk
- bowtie2
- chrysalis
- embree
- ispc
- joplin-desktop
- linuxPackages.sysdig (linuxPackages_5_4.sysdig)
- linuxPackages_4_14.sysdig
- linuxPackages_4_19.sysdig
- linuxPackages_5_10.sysdig (linuxPackages_latest.sysdig)
- linuxPackages_5_9.sysdig
- linuxPackages_hardened.sysdig
- linuxPackages_latest-libre.sysdig
- linuxPackages_latest_hardened.sysdig
- linuxPackages_latest_xen_dom0.sysdig
- linuxPackages_latest_xen_dom0_hardened.sysdig
- linuxPackages_lqx.sysdig
- linuxPackages_testing_bcachefs.sysdig
- linuxPackages_xen_dom0.sysdig
- linuxPackages_xen_dom0_hardened.sysdig
- linuxPackages_zen.sysdig
- marktext
- minetime
- mycrypto
- notable
- openimagedenoise
- pdal
- plexamp
- python37Packages.tiledb
- python38Packages.tiledb
- station
- sysdig
- tbb
- tiledb
- tusk
- unity3d
- zettlr
