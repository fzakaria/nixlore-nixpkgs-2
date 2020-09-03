From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.8.1 -> 5.8.5
Date: Thu, 03 Sep 2020 18:25:22 +0000
Message-ID: <96933.r482095214@nixpkgs.nixlore.dev>
In-Reply-To: <96933@nixpkgs.nixlore.dev>
References: <96933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96933#pullrequestreview-482095214
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 96933` [1](https://github.com/Mic92/nixpkgs-review)

  34 packages failed to build:
- linuxPackages_zen.amdgpu-pro

- linuxPackages_zen.anbox

- linuxPackages_zen.batman_adv

- linuxPackages_zen.can-isotp

- linuxPackages_zen.chipsec

- linuxPackages_zen.cryptodev

- linuxPackages_zen.ena

- linuxPackages_zen.exfat-nofuse

- linuxPackages_zen.ixgbevf

- linuxPackages_zen.lttng-modules

- linuxPackages_zen.mwprocapture

- linuxPackages_zen.mxu11x0

- linuxPackages_zen.ndiswrapper

- linuxPackages_zen.netatop

- linuxPackages_zen.nvidia_x11_legacy304

- linuxPackages_zen.nvidia_x11_legacy340

- linuxPackages_zen.nvidia_x11_legacy390

- linuxPackages_zen.nvidiabl

- linuxPackages_zen.openafs

- linuxPackages_zen.openafs_1_8

- linuxPackages_zen.phc-intel

- linuxPackages_zen.r8168

- linuxPackages_zen.rtl8723bs

- linuxPackages_zen.rtl8812au

- linuxPackages_zen.rtl8814au

- linuxPackages_zen.rtl8821au

- linuxPackages_zen.rtl8821cu

- linuxPackages_zen.rtl88x2bu

- linuxPackages_zen.rtl88xxau-aircrack

- linuxPackages_zen.rtlwifi_new

- linuxPackages_zen.sch_cake

- linuxPackages_zen.tbs

- linuxPackages_zen.virtualbox

- linuxPackages_zen.virtualboxGuestAdditions

  41 packages built:
- linuxPackages_zen.acpi_call

- linuxPackages_zen.asus-wmi-sensors

- linuxPackages_zen.bbswitch

- linuxPackages_zen.bcc

- linuxPackages_zen.bpftrace

- linuxPackages_zen.broadcom_sta

- linuxPackages_zen.cpupower

- linuxPackages_zen.ddcci-driver

- linuxPackages_zen.digimend

- linuxPackages_zen.dpdk

- linuxPackages_zen.evdi

- linuxPackages_zen.facetimehd

- linuxPackages_zen.fwts-efi-runtime

- linuxPackages_zen.hyperv-daemons

- linuxPackages_zen.intel-speed-select

- linuxPackages_zen.it87

- linuxPackages_zen.jool

- linux_zen (linuxPackages_zen.kernel)

- linuxPackages_zen.mba6x_bl

- linuxPackages_zen.nvidia_x11 (linuxPackages_zen.nvidia_x11_beta)

- linuxPackages_zen.openrazer

- linuxPackages_zen.perf

- linuxPackages_zen.ply

- linuxPackages_zen.r8125

- linuxPackages_zen.rtl8192eu

- linuxPackages_zen.rtl8821ce

- linuxPackages_zen.sysdig

- linuxPackages_zen.systemtap

- linuxPackages_zen.tmon

- linuxPackages_zen.tp_smapi

- linuxPackages_zen.turbostat

- linuxPackages_zen.tuxedo-keyboard

- linuxPackages_zen.usbip

- linuxPackages_zen.v4l2loopback

- linuxPackages_zen.v86d

- linuxPackages_zen.vhba

- linuxPackages_zen.x86_energy_perf_policy

- linuxPackages_zen.xpadneo

- linuxPackages_zen.zenpower

- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable)

- linuxPackages_zen.zfsUnstable

The kernel, ZFS and Nvidia work as expected.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
