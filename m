From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20200225.2 -> 20200923.2
Date: Tue, 29 Dec 2020 00:39:26 +0000
Message-ID: <107846.c751906796@nixpkgs.nixlore.dev>
In-Reply-To: <107846@nixpkgs.nixlore.dev>
References: <107846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107846#issuecomment-751906796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107846` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- google-cloud-cpp
- linuxPackages_4_4.sysdig
- linuxPackages_4_9.sysdig
- linuxPackages_hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.sysdig

  13 packages failed to build:

- linuxPackages-libre.sysdig
- or-tools
- python37Packages.mask-rcnn
- python37Packages.ortools
- python37Packages.tensorflow_2 (python37Packages.tensorflow-build_2)
- python38Packages.mask-rcnn
- python38Packages.ortools
- python38Packages.tensorflow_2 (python38Packages.tensorflow-build_2)
- python39Packages.ortools
- python39Packages.tensorflow_2 (python39Packages.tensorflow-build_2)
- rippled
- rippled-validator-keys-tool
- tts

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
