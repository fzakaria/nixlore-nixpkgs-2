From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux_xanmod: update and drop obsolete
Date: Tue, 01 Nov 2022 11:49:50 +0000
Message-ID: <198818.c1298401941@nixpkgs.nixlore.dev>
In-Reply-To: <198818@nixpkgs.nixlore.dev>
References: <198818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198818#issuecomment-1298401941
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 198818` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  27 packages marked as broken and skipped:

- linuxPackages_xanmod_latest.akvcam
- linuxPackages_xanmod_latest.ax99100
- linuxPackages_xanmod_latest.can-isotp
- linuxPackages_xanmod_latest.ena
- linuxPackages_xanmod_latest.intel-speed-select
- linuxPackages_xanmod_latest.ixgbevf
- linuxPackages_xanmod_latest.kvdo
- linuxPackages_xanmod_latest.mwprocapture
- linuxPackages_xanmod_latest.mxu11x0
- linuxPackages_xanmod_latest.ndiswrapper
- linuxPackages_xanmod_latest.nvidia_x11_legacy340
- linuxPackages_xanmod_latest.nvidia_x11_legacy390
- linuxPackages_xanmod_latest.nvidiabl
- linuxPackages_xanmod_latest.openafs
- linuxPackages_xanmod_latest.openafs_1_8
- linuxPackages_xanmod_latest.phc-intel
- linuxPackages_xanmod_latest.r8125
- linuxPackages_xanmod_latest.r8168
- linuxPackages_xanmod_latest.rtl8188eus-aircrack
- linuxPackages_xanmod_latest.rtl8192eu
- linuxPackages_xanmod_latest.rtl8723bs
- linuxPackages_xanmod_latest.rtl88xxau-aircrack
- linuxPackages_xanmod_latest.sch_cake
- linuxPackages_xanmod_latest.tbs
- linuxPackages_xanmod_latest.vmware
- linuxPackages_xanmod_latest.zfs
- linuxPackages_xanmod_latest.zfsStable

  8 packages failed to build:

- linuxPackages_xanmod_latest.apfs
- linuxPackages_xanmod_latest.evdi
- linuxPackages_xanmod_latest.lttng-modules
- linuxPackages_xanmod_latest.nvidia_x11_legacy470
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta_open
- linuxPackages_xanmod_latest.rtl8821ce
- linuxPackages_xanmod_latest.rtw88 (linuxPackages_xanmod_latest.rtlwifi_new)

  72 packages built:

- linuxPackages_xanmod_latest.acpi_call
- linuxPackages_xanmod_latest.asus-ec-sensors
- linuxPackages_xanmod_latest.asus-wmi-sensors
- linuxPackages_xanmod_latest.batman_adv
- linuxPackages_xanmod_latest.bbswitch
- linuxPackages_xanmod_latest.broadcom_sta
- linuxPackages_xanmod_latest.chipsec
- linuxPackages_xanmod_latest.cpupower
- linuxPackages_xanmod_latest.cryptodev
- linuxPackages_xanmod_latest.ddcci-driver
- linuxPackages_xanmod_latest.dddvb
- linuxPackages_xanmod_latest.digimend
- linuxPackages_xanmod_latest.dpdk
- linuxPackages_xanmod_latest.dpdk-kmods
- linuxPackages_xanmod_latest.facetimehd
- linuxPackages_xanmod_latest.fwts-efi-runtime
- linuxPackages_xanmod_latest.gcadapter-oc-kmod
- linuxPackages_xanmod_latest.hid-ite8291r3
- linuxPackages_xanmod_latest.hid-nintendo
- linuxPackages_xanmod_latest.hyperv-daemons
- linuxPackages_xanmod_latest.isgx
- linuxPackages_xanmod_latest.it87
- linuxPackages_xanmod_latest.ithc
- linuxPackages_xanmod_latest.jool
- linuxPackages_xanmod_latest.kernel
- linuxPackages_xanmod_latest.kvmfr
- linuxPackages_xanmod_latest.liquidtux
- linuxPackages_xanmod_latest.mba6x_bl
- linuxPackages_xanmod_latest.mbp2018-bridge-drv
- linuxPackages_xanmod_latest.netatop
- linuxPackages_xanmod_latest.new-lg4ff
- linuxPackages_xanmod_latest.nvidia_x11 (linuxPackages_xanmod_latest.nvidia_x11_beta)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxPackages_xanmod_latest.nvidia_x11_stable_open)
- linuxPackages_xanmod_latest.nvidia_x11_production
- linuxPackages_xanmod_latest.nvidia_x11_production_open
- linuxPackages_xanmod_latest.openrazer
- linuxPackages_xanmod_latest.perf
- linuxPackages_xanmod_latest.ply
- linuxPackages_xanmod_latest.prl-tools
- linuxPackages_xanmod_latest.qc71_laptop
- linuxPackages_xanmod_latest.rr-zen_workaround
- linuxPackages_xanmod_latest.rtl8189es
- linuxPackages_xanmod_latest.rtl8189fs
- linuxPackages_xanmod_latest.rtl8812au
- linuxPackages_xanmod_latest.rtl8814au
- linuxPackages_xanmod_latest.rtl8821au
- linuxPackages_xanmod_latest.rtl8821cu
- linuxPackages_xanmod_latest.rtl88x2bu
- linuxPackages_xanmod_latest.sysdig
- linuxPackages_xanmod_latest.system76
- linuxPackages_xanmod_latest.system76-acpi
- linuxPackages_xanmod_latest.system76-io
- linuxPackages_xanmod_latest.systemtap
- linuxPackages_xanmod_latest.tmon
- linuxPackages_xanmod_latest.tp_smapi
- linuxPackages_xanmod_latest.turbostat
- linuxPackages_xanmod_latest.tuxedo-keyboard
- linuxPackages_xanmod_latest.usbip
- linuxPackages_xanmod_latest.v4l2loopback
- linuxPackages_xanmod_latest.v86d
- linuxPackages_xanmod_latest.veikk-linux-driver
- linuxPackages_xanmod_latest.vendor-reset
- linuxPackages_xanmod_latest.vhba
- linuxPackages_xanmod_latest.virtio_vmmci
- linuxPackages_xanmod_latest.virtualbox
- linuxPackages_xanmod_latest.virtualboxGuestAdditions
- linuxPackages_xanmod_latest.vmm_clock
- linuxPackages_xanmod_latest.x86_energy_perf_policy
- linuxPackages_xanmod_latest.xone
- linuxPackages_xanmod_latest.xpadneo
- linuxPackages_xanmod_latest.zenpower
- linuxPackages_xanmod_latest.zfsUnstable
