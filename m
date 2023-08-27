From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 17.0.0 -> 17.0.2
Date: Sun, 27 Aug 2023 10:36:04 +0000
Message-ID: <251536.c1694631329@nixpkgs.nixlore.dev>
In-Reply-To: <251536@nixpkgs.nixlore.dev>
References: <251536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251536#issuecomment-1694631329
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 251536` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

8 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.vmware
- linuxKernel.packages.linux_4_14_hardened.vmware
- linuxKernel.packages.linux_4_19_hardened.vmware
- linuxKernel.packages.linux_5_4_hardened.vmware
- linuxPackages_4_14_hardened.vmware
- linuxPackages_4_19_hardened.vmware
- linuxPackages_5_4_hardened.vmware
- linuxPackages_hardkernel_latest.vmware

5 packages failed to build:

- linuxPackages_latest.vmware
- linuxPackages_6_4_hardened.vmware
- linuxPackages_latest-libre.vmware
- linuxPackages_testing_bcachefs.vmware
- linuxPackages_xanmod_latest.vmware
