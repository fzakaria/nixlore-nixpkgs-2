From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_hardkernel_4_14: 4.14.165-172 -> 4.14.180-176
Date: Sun, 29 Nov 2020 03:15:01 +0000
Message-ID: <93017.c735328298@nixpkgs.nixlore.dev>
In-Reply-To: <93017@nixpkgs.nixlore.dev>
References: <93017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93017#issuecomment-735328298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 93017` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  136 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.acpi_call
- linuxPackages_hardkernel_4_14.amdgpu-pro
- linuxPackages_hardkernel_4_14.anbox
- linuxPackages_hardkernel_4_14.asus-wmi-sensors
- linuxPackages_hardkernel_4_14.batman_adv
- linuxPackages_hardkernel_4_14.bbswitch
- linuxPackages_hardkernel_4_14.bcc
- linuxPackages_hardkernel_4_14.bpftrace
- linuxPackages_hardkernel_4_14.broadcom_sta
- linuxPackages_hardkernel_4_14.can-isotp
- linuxPackages_hardkernel_4_14.chipsec
- linuxPackages_hardkernel_4_14.cryptodev
- linuxPackages_hardkernel_4_14.ddcci-driver
- linuxPackages_hardkernel_4_14.deepin-anything
- linuxPackages_hardkernel_4_14.digimend
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_4_14.ena
- linuxPackages_hardkernel_4_14.evdi
- linuxPackages_hardkernel_4_14.exfat-nofuse
- linuxPackages_hardkernel_4_14.facetimehd
- linuxPackages_hardkernel_4_14.fwts-efi-runtime
- linuxPackages_hardkernel_4_14.it87
- linuxPackages_hardkernel_4_14.ixgbevf
- linuxPackages_hardkernel_4_14.jool
- linuxPackages_hardkernel_4_14.lttng-modules
- linuxPackages_hardkernel_4_14.mba6x_bl
- linuxPackages_hardkernel_4_14.mwprocapture
- linuxPackages_hardkernel_4_14.mxu11x0
- linuxPackages_hardkernel_4_14.ndiswrapper
- linuxPackages_hardkernel_4_14.netatop
- linuxPackages_hardkernel_4_14.nvidia_x11
- linuxPackages_hardkernel_4_14.nvidia_x11_beta
- linuxPackages_hardkernel_4_14.nvidia_x11_legacy304
- linuxPackages_hardkernel_4_14.nvidia_x11_legacy340
- linuxPackages_hardkernel_4_14.nvidia_x11_legacy390
- linuxPackages_hardkernel_4_14.nvidiabl
- linuxPackages_hardkernel_4_14.openafs
- linuxPackages_hardkernel_4_14.openafs_1_8
- linuxPackages_hardkernel_4_14.openrazer
- linuxPackages_hardkernel_4_14.phc-intel
- linuxPackages_hardkernel_4_14.prl-tools
- linuxPackages_hardkernel_4_14.r8125
- linuxPackages_hardkernel_4_14.r8168
- linuxPackages_hardkernel_4_14.rtl8192eu
- linuxPackages_hardkernel_4_14.rtl8723bs
- linuxPackages_hardkernel_4_14.rtl8812au
- linuxPackages_hardkernel_4_14.rtl8814au
- linuxPackages_hardkernel_4_14.rtl8821au
- linuxPackages_hardkernel_4_14.rtl8821ce
- linuxPackages_hardkernel_4_14.rtl88x2bu
- linuxPackages_hardkernel_4_14.rtl88xxau-aircrack
- linuxPackages_hardkernel_4_14.rtlwifi_new
- linuxPackages_hardkernel_4_14.sch_cake
- linuxPackages_hardkernel_4_14.sysdig
- linuxPackages_hardkernel_4_14.systemtap
- linuxPackages_hardkernel_4_14.tbs
- linuxPackages_hardkernel_4_14.tp_smapi
- linuxPackages_hardkernel_4_14.tuxedo-keyboard
- linuxPackages_hardkernel_4_14.v4l2loopback
- linuxPackages_hardkernel_4_14.v86d
- linuxPackages_hardkernel_4_14.vhba
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_4_14.virtualboxGuestAdditions
- linuxPackages_hardkernel_4_14.wireguard
- linuxPackages_hardkernel_4_14.zenpower
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.acpi_call
- linuxPackages_hardkernel_latest.amdgpu-pro
- linuxPackages_hardkernel_latest.anbox
- linuxPackages_hardkernel_latest.asus-wmi-sensors
- linuxPackages_hardkernel_latest.batman_adv
- linuxPackages_hardkernel_latest.bbswitch
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_hardkernel_latest.bpftrace
- linuxPackages_hardkernel_latest.broadcom_sta
- linuxPackages_hardkernel_latest.can-isotp
- linuxPackages_hardkernel_latest.chipsec
- linuxPackages_hardkernel_latest.cryptodev
- linuxPackages_hardkernel_latest.ddcci-driver
- linuxPackages_hardkernel_latest.deepin-anything
- linuxPackages_hardkernel_latest.digimend
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_hardkernel_latest.ena
- linuxPackages_hardkernel_latest.evdi
- linuxPackages_hardkernel_latest.exfat-nofuse
- linuxPackages_hardkernel_latest.facetimehd
- linuxPackages_hardkernel_latest.fwts-efi-runtime
- linuxPackages_hardkernel_latest.it87
- linuxPackages_hardkernel_latest.ixgbevf
- linuxPackages_hardkernel_latest.jool
- linuxPackages_hardkernel_latest.lttng-modules
- linuxPackages_hardkernel_latest.mba6x_bl
- linuxPackages_hardkernel_latest.mwprocapture
- linuxPackages_hardkernel_latest.mxu11x0
- linuxPackages_hardkernel_latest.ndiswrapper
- linuxPackages_hardkernel_latest.netatop
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11_beta
- linuxPackages_hardkernel_latest.nvidia_x11_legacy304
- linuxPackages_hardkernel_latest.nvidia_x11_legacy340
- linuxPackages_hardkernel_latest.nvidia_x11_legacy390
- linuxPackages_hardkernel_latest.nvidiabl
- linuxPackages_hardkernel_latest.openafs
- linuxPackages_hardkernel_latest.openafs_1_8
- linuxPackages_hardkernel_latest.openrazer
- linuxPackages_hardkernel_latest.phc-intel
- linuxPackages_hardkernel_latest.prl-tools
- linuxPackages_hardkernel_latest.r8125
- linuxPackages_hardkernel_latest.r8168
- linuxPackages_hardkernel_latest.rtl8192eu
- linuxPackages_hardkernel_latest.rtl8723bs
- linuxPackages_hardkernel_latest.rtl8812au
- linuxPackages_hardkernel_latest.rtl8814au
- linuxPackages_hardkernel_latest.rtl8821au
- linuxPackages_hardkernel_latest.rtl8821ce
- linuxPackages_hardkernel_latest.rtl88x2bu
- linuxPackages_hardkernel_latest.rtl88xxau-aircrack
- linuxPackages_hardkernel_latest.rtlwifi_new
- linuxPackages_hardkernel_latest.sch_cake
- linuxPackages_hardkernel_latest.sysdig
- linuxPackages_hardkernel_latest.systemtap
- linuxPackages_hardkernel_latest.tbs
- linuxPackages_hardkernel_latest.tp_smapi
- linuxPackages_hardkernel_latest.tuxedo-keyboard
- linuxPackages_hardkernel_latest.v4l2loopback
- linuxPackages_hardkernel_latest.v86d
- linuxPackages_hardkernel_latest.vhba
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.virtualboxGuestAdditions
- linuxPackages_hardkernel_latest.wireguard
- linuxPackages_hardkernel_latest.zenpower
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable

  7 packages built:

- linuxPackages_hardkernel_4_14.cpupower (linuxPackages_hardkernel_latest.cpupower)
- linuxPackages_hardkernel_4_14.perf (linuxPackages_hardkernel_latest.perf)
- linuxPackages_hardkernel_4_14.ply (linuxPackages_hardkernel_latest.ply)
- linuxPackages_hardkernel_4_14.tmon (linuxPackages_hardkernel_latest.tmon)
- linuxPackages_hardkernel_4_14.turbostat (linuxPackages_hardkernel_latest.turbostat)
- linuxPackages_hardkernel_4_14.usbip (linuxPackages_hardkernel_latest.usbip)
- linuxPackages_hardkernel_4_14.x86_energy_perf_policy (linuxPackages_hardkernel_latest.x86_energy_perf_policy)
