From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ipu6 webcam support
Date: Tue, 14 Feb 2023 17:40:41 +0000
Message-ID: <212799.c1430132063@nixpkgs.nixlore.dev>
In-Reply-To: <212799@nixpkgs.nixlore.dev>
References: <212799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212799#issuecomment-1430132063
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 212799` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_14.ipu6-drivers
- linuxKernel.packages.linux_4_14.ivsc-driver
- linuxKernel.packages.linux_4_14_hardened.ipu6-drivers
- linuxKernel.packages.linux_4_14_hardened.ivsc-driver
- linuxKernel.packages.linux_4_19.ipu6-drivers
- linuxKernel.packages.linux_4_19.ivsc-driver
- linuxKernel.packages.linux_4_19_hardened.ipu6-drivers
- linuxKernel.packages.linux_4_19_hardened.ivsc-driver
- linuxKernel.packages.linux_5_10.ipu6-drivers
- linuxKernel.packages.linux_5_10.ivsc-driver
- linuxKernel.packages.linux_5_10_hardened.ipu6-drivers
- linuxKernel.packages.linux_5_10_hardened.ivsc-driver
- linuxKernel.packages.linux_5_4.ipu6-drivers
- linuxKernel.packages.linux_5_4.ivsc-driver

  28 packages built:

- gst_all_1.icamerasrc
- ipu6-camera-bin
- ipu6-camera-hal
- ipu6ep-camera-bin
- ipu6ep-camera-hal
- ivsc-firmware
- linuxKernel.packages.linux_5_15.ipu6-drivers
- linuxKernel.packages.linux_5_15.ivsc-driver
- linuxKernel.packages.linux_hardened.ipu6-drivers (linuxKernel.packages.linux_5_15_hardened.ipu6-drivers)
- linuxKernel.packages.linux_hardened.ivsc-driver (linuxKernel.packages.linux_5_15_hardened.ivsc-driver)
- linuxKernel.packages.linux_6_1.ipu6-drivers
- linuxKernel.packages.linux_6_1.ivsc-driver
- linuxKernel.packages.linux_6_1_hardened.ipu6-drivers
- linuxKernel.packages.linux_6_1_hardened.ivsc-driver
- linuxKernel.packages.linux_latest_libre.ipu6-drivers
- linuxKernel.packages.linux_latest_libre.ivsc-driver
- linuxKernel.packages.linux_libre.ipu6-drivers
- linuxKernel.packages.linux_libre.ivsc-driver
- linuxKernel.packages.linux_lqx.ipu6-drivers
- linuxKernel.packages.linux_lqx.ivsc-driver
- linuxKernel.packages.linux_testing_bcachefs.ipu6-drivers
- linuxKernel.packages.linux_testing_bcachefs.ivsc-driver
- linuxKernel.packages.linux_xanmod.ipu6-drivers
- linuxKernel.packages.linux_xanmod.ivsc-driver
- linuxKernel.packages.linux_xanmod_latest.ipu6-drivers (linuxKernel.packages.linux_xanmod_stable.ipu6-drivers)
- linuxKernel.packages.linux_xanmod_latest.ivsc-driver (linuxKernel.packages.linux_xanmod_stable.ivsc-driver)
- linuxKernel.packages.linux_zen.ipu6-drivers
- linuxKernel.packages.linux_zen.ivsc-driver
