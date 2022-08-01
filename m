From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_lqx: 5.18.15-lqx1 -> 5.18.15-lqx2
Date: Mon, 01 Aug 2022 17:35:37 +0000
Message-ID: <184603.c1201508184@nixpkgs.nixlore.dev>
In-Reply-To: <184603@nixpkgs.nixlore.dev>
References: <184603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184603#issuecomment-1201508184
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 184603` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  60 packages marked as broken and skipped:

- linuxKernel.packages.linux_lqx.akvcam
- linuxKernel.packages.linux_lqx.ax99100
- linuxKernel.packages.linux_lqx.bbswitch
- linuxKernel.packages.linux_lqx.can-isotp
- linuxKernel.packages.linux_lqx.dddvb
- linuxKernel.packages.linux_lqx.dpdk
- linuxKernel.packages.linux_lqx.dpdk-kmods
- linuxKernel.packages.linux_lqx.ena
- linuxKernel.packages.linux_lqx.intel-speed-select
- linuxKernel.packages.linux_lqx.ixgbevf
- linuxKernel.packages.linux_lqx.kvdo
- linuxKernel.packages.linux_lqx.lttng-modules
- linuxKernel.packages.linux_lqx.mwprocapture
- linuxKernel.packages.linux_lqx.mxu11x0
- linuxKernel.packages.linux_lqx.ndiswrapper
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy340
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_lqx.nvidiabl
- linuxKernel.packages.linux_lqx.openafs_1_9
- linuxKernel.packages.linux_lqx.phc-intel
- linuxKernel.packages.linux_lqx.r8125
- linuxKernel.packages.linux_lqx.r8168
- linuxKernel.packages.linux_lqx.rtl8188eus-aircrack
- linuxKernel.packages.linux_lqx.rtl8189es
- linuxKernel.packages.linux_lqx.rtl8192eu
- linuxKernel.packages.linux_lqx.rtl8723bs
- linuxKernel.packages.linux_lqx.rtl8812au
- linuxKernel.packages.linux_lqx.rtl88xxau-aircrack
- linuxKernel.packages.linux_lqx.sch_cake
- linuxKernel.packages.linux_lqx.tbs
- linuxPackages_lqx.akvcam
- linuxPackages_lqx.ax99100
- linuxPackages_lqx.bbswitch
- linuxPackages_lqx.can-isotp
- linuxPackages_lqx.dddvb
- linuxPackages_lqx.dpdk
- linuxPackages_lqx.dpdk-kmods
- linuxPackages_lqx.ena
- linuxPackages_lqx.intel-speed-select
- linuxPackages_lqx.ixgbevf
- linuxPackages_lqx.kvdo
- linuxPackages_lqx.lttng-modules
- linuxPackages_lqx.mwprocapture
- linuxPackages_lqx.mxu11x0
- linuxPackages_lqx.ndiswrapper
- linuxPackages_lqx.nvidia_x11_legacy340
- linuxPackages_lqx.nvidia_x11_vulkan_beta
- linuxPackages_lqx.nvidiabl
- linuxPackages_lqx.openafs_1_9
- linuxPackages_lqx.phc-intel
- linuxPackages_lqx.r8125
- linuxPackages_lqx.r8168
- linuxPackages_lqx.rtl8188eus-aircrack
- linuxPackages_lqx.rtl8189es
- linuxPackages_lqx.rtl8192eu
- linuxPackages_lqx.rtl8723bs
- linuxPackages_lqx.rtl8812au
- linuxPackages_lqx.rtl88xxau-aircrack
- linuxPackages_lqx.sch_cake
- linuxPackages_lqx.tbs

  73 packages built:

- linuxPackages_lqx.kernel (linuxKernel.kernels.linux_lqx)
- linuxPackages_lqx.acpi_call (linuxKernel.packages.linux_lqx.acpi_call)
- linuxPackages_lqx.apfs (linuxKernel.packages.linux_lqx.apfs)
- linuxPackages_lqx.asus-ec-sensors (linuxKernel.packages.linux_lqx.asus-ec-sensors)
- linuxPackages_lqx.asus-wmi-sensors (linuxKernel.packages.linux_lqx.asus-wmi-sensors)
- linuxPackages_lqx.batman_adv (linuxKernel.packages.linux_lqx.batman_adv)
- linuxPackages_lqx.broadcom_sta (linuxKernel.packages.linux_lqx.broadcom_sta)
- linuxPackages_lqx.chipsec (linuxKernel.packages.linux_lqx.chipsec)
- linuxPackages_lqx.cpupower (linuxKernel.packages.linux_lqx.cpupower)
- linuxPackages_lqx.cryptodev (linuxKernel.packages.linux_lqx.cryptodev)
- linuxPackages_lqx.ddcci-driver (linuxKernel.packages.linux_lqx.ddcci-driver)
- linuxPackages_lqx.digimend (linuxKernel.packages.linux_lqx.digimend)
- linuxPackages_lqx.evdi (linuxKernel.packages.linux_lqx.evdi)
- linuxPackages_lqx.facetimehd (linuxKernel.packages.linux_lqx.facetimehd)
- linuxPackages_lqx.fwts-efi-runtime (linuxKernel.packages.linux_lqx.fwts-efi-runtime)
- linuxPackages_lqx.gcadapter-oc-kmod (linuxKernel.packages.linux_lqx.gcadapter-oc-kmod)
- linuxPackages_lqx.hid-ite8291r3 (linuxKernel.packages.linux_lqx.hid-ite8291r3)
- linuxPackages_lqx.hid-nintendo (linuxKernel.packages.linux_lqx.hid-nintendo)
- linuxPackages_lqx.hyperv-daemons (linuxKernel.packages.linux_lqx.hyperv-daemons)
- linuxPackages_lqx.isgx (linuxKernel.packages.linux_lqx.isgx)
- linuxPackages_lqx.it87 (linuxKernel.packages.linux_lqx.it87)
- linuxPackages_lqx.ithc (linuxKernel.packages.linux_lqx.ithc)
- linuxPackages_lqx.jool (linuxKernel.packages.linux_lqx.jool)
- linuxPackages_lqx.kvmfr (linuxKernel.packages.linux_lqx.kvmfr)
- linuxPackages_lqx.liquidtux (linuxKernel.packages.linux_lqx.liquidtux)
- linuxPackages_lqx.mba6x_bl (linuxKernel.packages.linux_lqx.mba6x_bl)
- linuxPackages_lqx.mbp2018-bridge-drv (linuxKernel.packages.linux_lqx.mbp2018-bridge-drv)
- linuxPackages_lqx.netatop (linuxKernel.packages.linux_lqx.netatop)
- linuxPackages_lqx.new-lg4ff (linuxKernel.packages.linux_lqx.new-lg4ff)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11)
- linuxPackages_lqx.nvidia_x11_beta (linuxKernel.packages.linux_lqx.nvidia_x11_beta)
- linuxPackages_lqx.nvidia_x11_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_beta_open)
- linuxPackages_lqx.nvidia_x11_legacy390 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy390)
- linuxPackages_lqx.nvidia_x11_legacy470 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy470)
- linuxPackages_lqx.openafs (linuxKernel.packages.linux_lqx.openafs ,linuxPackages_lqx.openafs_1_8)
- linuxPackages_lqx.openrazer (linuxKernel.packages.linux_lqx.openrazer)
- linuxPackages_lqx.perf (linuxKernel.packages.linux_lqx.perf)
- linuxPackages_lqx.ply (linuxKernel.packages.linux_lqx.ply)
- linuxPackages_lqx.prl-tools (linuxKernel.packages.linux_lqx.prl-tools)
- linuxPackages_lqx.qc71_laptop (linuxKernel.packages.linux_lqx.qc71_laptop)
- linuxPackages_lqx.rr-zen_workaround (linuxKernel.packages.linux_lqx.rr-zen_workaround)
- linuxPackages_lqx.rtl8189fs (linuxKernel.packages.linux_lqx.rtl8189fs)
- linuxPackages_lqx.rtl8814au (linuxKernel.packages.linux_lqx.rtl8814au)
- linuxPackages_lqx.rtl8821au (linuxKernel.packages.linux_lqx.rtl8821au)
- linuxPackages_lqx.rtl8821ce (linuxKernel.packages.linux_lqx.rtl8821ce)
- linuxPackages_lqx.rtl8821cu (linuxKernel.packages.linux_lqx.rtl8821cu)
- linuxPackages_lqx.rtl88x2bu (linuxKernel.packages.linux_lqx.rtl88x2bu)
- linuxPackages_lqx.rtw88 (linuxPackages_lqx.rtlwifi_new)
- linuxPackages_lqx.sysdig (linuxKernel.packages.linux_lqx.sysdig)
- linuxPackages_lqx.system76 (linuxKernel.packages.linux_lqx.system76)
- linuxPackages_lqx.system76-acpi (linuxKernel.packages.linux_lqx.system76-acpi)
- linuxPackages_lqx.system76-io (linuxKernel.packages.linux_lqx.system76-io)
- linuxPackages_lqx.systemtap (linuxKernel.packages.linux_lqx.systemtap)
- linuxPackages_lqx.tmon (linuxKernel.packages.linux_lqx.tmon)
- linuxPackages_lqx.tp_smapi (linuxKernel.packages.linux_lqx.tp_smapi)
- linuxPackages_lqx.turbostat (linuxKernel.packages.linux_lqx.turbostat)
- linuxPackages_lqx.tuxedo-keyboard (linuxKernel.packages.linux_lqx.tuxedo-keyboard)
- linuxPackages_lqx.usbip (linuxKernel.packages.linux_lqx.usbip)
- linuxPackages_lqx.v4l2loopback (linuxKernel.packages.linux_lqx.v4l2loopback)
- linuxPackages_lqx.v86d (linuxKernel.packages.linux_lqx.v86d)
- linuxPackages_lqx.veikk-linux-driver (linuxKernel.packages.linux_lqx.veikk-linux-driver)
- linuxPackages_lqx.vendor-reset (linuxKernel.packages.linux_lqx.vendor-reset)
- linuxPackages_lqx.vhba (linuxKernel.packages.linux_lqx.vhba)
- linuxPackages_lqx.virtio_vmmci (linuxKernel.packages.linux_lqx.virtio_vmmci)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_lqx.virtualboxGuestAdditions (linuxKernel.packages.linux_lqx.virtualboxGuestAdditions)
- linuxPackages_lqx.vmm_clock (linuxKernel.packages.linux_lqx.vmm_clock)
- linuxPackages_lqx.vmware (linuxKernel.packages.linux_lqx.vmware)
- linuxPackages_lqx.x86_energy_perf_policy (linuxKernel.packages.linux_lqx.x86_energy_perf_policy)
- linuxPackages_lqx.xone (linuxKernel.packages.linux_lqx.xone)
- linuxPackages_lqx.xpadneo (linuxKernel.packages.linux_lqx.xpadneo)
- linuxPackages_lqx.zenpower (linuxKernel.packages.linux_lqx.zenpower)
- linuxPackages_lqx.zfs (linuxKernel.packages.linux_lqx.zfs ,linuxPackages_lqx.zfsStable ,linuxPackages_lqx.zfsUnstable)
