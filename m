From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_lqx: 5.12.14 -> 5.12.17
Date: Sat, 17 Jul 2021 22:00:42 +0000
Message-ID: <130378.c881965304@nixpkgs.nixlore.dev>
In-Reply-To: <130378@nixpkgs.nixlore.dev>
References: <130378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130378#issuecomment-881965304
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130378` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxPackages_lqx.anbox
- linuxPackages_lqx.ixgbevf
- linuxPackages_lqx.mxu11x0
- linuxPackages_lqx.ndiswrapper
- linuxPackages_lqx.phc-intel
- linuxPackages_lqx.r8125
- linuxPackages_lqx.rtl8723bs
- linuxPackages_lqx.sch_cake
- linuxPackages_lqx.tbs

  5 packages failed to build:

- linuxPackages_lqx.amdgpu-pro
- linuxPackages_lqx.nvidia_x11_legacy340
- linuxPackages_lqx.nvidia_x11_vulkan_beta
- linuxPackages_lqx.openafs (linuxPackages_lqx.openafs_1_8)
- linuxPackages_lqx.openafs_1_9

  75 packages built:

- linuxPackages_lqx.acpi_call
- linuxPackages_lqx.akvcam
- linuxPackages_lqx.apfs
- linuxPackages_lqx.asus-wmi-sensors
- linuxPackages_lqx.batman_adv
- linuxPackages_lqx.bbswitch
- linuxPackages_lqx.bcc
- linuxPackages_lqx.bpftrace
- linuxPackages_lqx.broadcom_sta
- linuxPackages_lqx.can-isotp
- linuxPackages_lqx.chipsec
- linuxPackages_lqx.cpupower
- linuxPackages_lqx.cryptodev
- linuxPackages_lqx.ddcci-driver
- linuxPackages_lqx.digimend
- linuxPackages_lqx.dpdk-kmods
- linuxPackages_lqx.ena
- linuxPackages_lqx.evdi
- linuxPackages_lqx.facetimehd
- linuxPackages_lqx.fwts-efi-runtime
- linuxPackages_lqx.gcadapter-oc-kmod
- linuxPackages_lqx.hid-nintendo
- linuxPackages_lqx.hyperv-daemons
- linuxPackages_lqx.intel-speed-select
- linuxPackages_lqx.isgx
- linuxPackages_lqx.it87
- linuxPackages_lqx.jool
- linux_lqx (linuxPackages_lqx.kernel)
- linuxPackages_lqx.kvmfr
- linuxPackages_lqx.lttng-modules
- linuxPackages_lqx.mba6x_bl
- linuxPackages_lqx.mbp2018-bridge-drv
- linuxPackages_lqx.mwprocapture
- linuxPackages_lqx.netatop
- linuxPackages_lqx.nvidia_x11
- linuxPackages_lqx.nvidia_x11_beta
- linuxPackages_lqx.nvidia_x11_legacy390
- linuxPackages_lqx.nvidiabl
- linuxPackages_lqx.oci-seccomp-bpf-hook
- linuxPackages_lqx.openrazer
- linuxPackages_lqx.perf
- linuxPackages_lqx.ply
- linuxPackages_lqx.r8168
- linuxPackages_lqx.rtl8188eus-aircrack
- linuxPackages_lqx.rtl8192eu
- linuxPackages_lqx.rtl8812au
- linuxPackages_lqx.rtl8814au
- linuxPackages_lqx.rtl8821au
- linuxPackages_lqx.rtl8821ce
- linuxPackages_lqx.rtl8821cu
- linuxPackages_lqx.rtl88x2bu
- linuxPackages_lqx.rtl88xxau-aircrack
- linuxPackages_lqx.rtw88 (linuxPackages_lqx.rtlwifi_new)
- linuxPackages_lqx.rtw89
- linuxPackages_lqx.sysdig
- linuxPackages_lqx.system76
- linuxPackages_lqx.system76-acpi
- linuxPackages_lqx.system76-io
- linuxPackages_lqx.systemtap
- linuxPackages_lqx.tmon
- linuxPackages_lqx.tp_smapi
- linuxPackages_lqx.turbostat
- linuxPackages_lqx.tuxedo-keyboard
- linuxPackages_lqx.usbip
- linuxPackages_lqx.v4l2loopback
- linuxPackages_lqx.v86d
- linuxPackages_lqx.veikk-linux-driver
- linuxPackages_lqx.vendor-reset
- linuxPackages_lqx.vhba
- linuxPackages_lqx.virtualbox
- linuxPackages_lqx.virtualboxGuestAdditions
- linuxPackages_lqx.x86_energy_perf_policy
- linuxPackages_lqx.xpadneo
- linuxPackages_lqx.zenpower
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsStable ,linuxPackages_lqx.zfsUnstable)
