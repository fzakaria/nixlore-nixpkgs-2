From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20200225.2 -> 20200923.2
Date: Mon, 18 Jan 2021 08:27:35 +0000
Message-ID: <107846.c762076560@nixpkgs.nixlore.dev>
In-Reply-To: <107846@nixpkgs.nixlore.dev>
References: <107846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107846#issuecomment-762076560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 107846` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

7 packages marked as broken and skipped:

- google-cloud-cpp
- linuxPackages_4_4.sysdig
- linuxPackages_4_9.sysdig
- linuxPackages_hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.sysdig
- python39Packages.tensorflow-build_2
- python39Packages.tensorflow_2

  13 packages failed to build and are new build failures:

- linuxPackages-libre.sysdig: log was empty
- or-tools: log https://termbin.com/5hud <https://termbin.com/5hud>
- python37Packages.mask-rcnn: log was empty
- python37Packages.ortools: log https://termbin.com/rlf5 <https://termbin.com/rlf5>
- python37Packages.tensorflow_2: log was empty
- (python37Packages.tensorflow-build_2): log was empty
- python38Packages.mask-rcnn: log was empty
- python38Packages.ortools: log https://termbin.com/3944 <https://termbin.com/3944>
- python38Packages.tensorflow_2: log was empty
- (python38Packages.tensorflow-build_2): log was empty
- python39Packages.ortools: log https://termbin.com/4mx3 <https://termbin.com/4mx3>
- rippled: log https://termbin.com/u7bj <https://termbin.com/u7bj>
- rippled-validator-keys-tool: log was empty

21 packages built:

- abseil-cpp
- bear
- grpc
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
- murmur
- qv2ray
- sysdig
