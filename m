From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2: init at unstable 2021-11-30
Date: Wed, 01 Dec 2021 12:22:44 +0000
Message-ID: <124000.c983589919@nixpkgs.nixlore.dev>
In-Reply-To: <124000@nixpkgs.nixlore.dev>
References: <124000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124000#issuecomment-983589919
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124000` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  28 packages built:

- linuxKernel.packages.linux_4_14.virtualbox
- linuxKernel.packages.linux_4_14_hardened.virtualbox
- linuxKernel.packages.linux_4_19.virtualbox
- linuxKernel.packages.linux_4_19_hardened.virtualbox
- linuxKernel.packages.linux_4_4.virtualbox
- linuxKernel.packages.linux_4_9.virtualbox
- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxKernel.packages.linux_5_14.virtualbox
- linuxKernel.packages.linux_5_14_hardened.virtualbox
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_15_hardened.virtualbox
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_5_4_hardened.virtualbox
- linuxKernel.packages.linux_latest_libre.virtualbox
- linuxKernel.packages.linux_libre.virtualbox
- linuxKernel.packages.linux_lqx.virtualbox
- linuxKernel.packages.linux_testing_bcachefs.virtualbox
- linuxKernel.packages.linux_xanmod.virtualbox
- linuxKernel.packages.linux_zen.virtualbox
- open-watcom-bin
- open-watcom-bin-unwrapped
- open-watcom-v2
- open-watcom-v2-unwrapped
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack

Result of `nixpkgs-review pr 124000` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- open-watcom-v2
- open-watcom-v2-unwrapped

New tests pass on both platforms, I think I'm ready for a review :partying_face:.
