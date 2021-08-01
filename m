From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_zen: 5.13.5 -> 5.13.7
Date: Sun, 01 Aug 2021 07:36:08 +0000
Message-ID: <132247.c890468404@nixpkgs.nixlore.dev>
In-Reply-To: <132247@nixpkgs.nixlore.dev>
References: <132247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132247#issuecomment-890468404
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132247` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxPackages_zen.anbox
- linuxPackages_zen.ixgbevf
- linuxPackages_zen.mxu11x0
- linuxPackages_zen.ndiswrapper
- linuxPackages_zen.phc-intel
- linuxPackages_zen.r8125
- linuxPackages_zen.rtl8723bs
- linuxPackages_zen.sch_cake
- linuxPackages_zen.tbs

  8 packages failed to build:

- linuxPackages_zen.amdgpu-pro
- linuxPackages_zen.evdi
- linuxPackages_zen.nvidia_x11_legacy340
- linuxPackages_zen.nvidia_x11_legacy390
- linuxPackages_zen.nvidia_x11_vulkan_beta
- linuxPackages_zen.openafs (linuxPackages_zen.openafs_1_8)
- linuxPackages_zen.openafs_1_9
- linuxPackages_zen.virtualboxGuestAdditions

  73 packages built:

- linuxPackages_zen.acpi_call
- linuxPackages_zen.akvcam
- linuxPackages_zen.apfs
- linuxPackages_zen.asus-wmi-sensors
- linuxPackages_zen.batman_adv
- linuxPackages_zen.bbswitch
- linuxPackages_zen.bcc
- linuxPackages_zen.bpftrace
- linuxPackages_zen.broadcom_sta
- linuxPackages_zen.can-isotp
- linuxPackages_zen.chipsec
- linuxPackages_zen.cpupower
- linuxPackages_zen.cryptodev
- linuxPackages_zen.ddcci-driver
- linuxPackages_zen.digimend
- linuxPackages_zen.dpdk-kmods
- linuxPackages_zen.ena
- linuxPackages_zen.facetimehd
- linuxPackages_zen.fwts-efi-runtime
- linuxPackages_zen.gcadapter-oc-kmod
- linuxPackages_zen.hid-nintendo
- linuxPackages_zen.hyperv-daemons
- linuxPackages_zen.intel-speed-select
- linuxPackages_zen.isgx
- linuxPackages_zen.it87
- linuxPackages_zen.jool
- linux_zen (linuxPackages_zen.kernel)
- linuxPackages_zen.kvmfr
- linuxPackages_zen.lttng-modules
- linuxPackages_zen.mba6x_bl
- linuxPackages_zen.mbp2018-bridge-drv
- linuxPackages_zen.mwprocapture
- linuxPackages_zen.netatop
- linuxPackages_zen.nvidia_x11
- linuxPackages_zen.nvidia_x11_beta
- linuxPackages_zen.nvidiabl
- linuxPackages_zen.oci-seccomp-bpf-hook
- linuxPackages_zen.openrazer
- linuxPackages_zen.perf
- linuxPackages_zen.ply
- linuxPackages_zen.r8168
- linuxPackages_zen.rtl8188eus-aircrack
- linuxPackages_zen.rtl8192eu
- linuxPackages_zen.rtl8812au
- linuxPackages_zen.rtl8814au
- linuxPackages_zen.rtl8821au
- linuxPackages_zen.rtl8821ce
- linuxPackages_zen.rtl8821cu
- linuxPackages_zen.rtl88x2bu
- linuxPackages_zen.rtl88xxau-aircrack
- linuxPackages_zen.rtw88 (linuxPackages_zen.rtlwifi_new)
- linuxPackages_zen.rtw89
- linuxPackages_zen.sysdig
- linuxPackages_zen.system76
- linuxPackages_zen.system76-acpi
- linuxPackages_zen.system76-io
- linuxPackages_zen.systemtap
- linuxPackages_zen.tmon
- linuxPackages_zen.tp_smapi
- linuxPackages_zen.turbostat
- linuxPackages_zen.tuxedo-keyboard
- linuxPackages_zen.usbip
- linuxPackages_zen.v4l2loopback
- linuxPackages_zen.v86d
- linuxPackages_zen.veikk-linux-driver
- linuxPackages_zen.vendor-reset
- linuxPackages_zen.vhba
- linuxPackages_zen.virtualbox
- linuxPackages_zen.x86_energy_perf_policy
- linuxPackages_zen.xmm7360-pci
- linuxPackages_zen.xpadneo
- linuxPackages_zen.zenpower
- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable ,linuxPackages_zen.zfsUnstable)
