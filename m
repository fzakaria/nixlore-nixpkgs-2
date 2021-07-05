From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] linux_xanmod: 5.12.12 -> 5.12.13
Date: Mon, 05 Jul 2021 21:54:58 +0000
Message-ID: <128006.r699428466@nixpkgs.nixlore.dev>
In-Reply-To: <128006@nixpkgs.nixlore.dev>
References: <128006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128006#pullrequestreview-699428466
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
https://github.com/NixOS/nixpkgs/pull/128006

10 packages marked as broken and skipped:
linuxPackages_xanmod.anbox linuxPackages_xanmod.dpdk linuxPackages_xanmod.ixgbevf linuxPackages_xanmod.lttng-modules linuxPackages_xanmod.ndiswrapper linuxPackages_xanmod.phc-intel linuxPackages_xanmod.r8125 linuxPackages_xanmod.rtl8723bs linuxPackages_xanmod.sch_cake linuxPackages_xanmod.tbs

7 packages failed to build:
linuxPackages_xanmod.amdgpu-pro linuxPackages_xanmod.mxu11x0 linuxPackages_xanmod.nvidia_x11_legacy340 linuxPackages_xanmod.nvidia_x11_vulkan_beta linuxPackages_xanmod.openafs linuxPackages_xanmod.openafs_1_9 linuxPackages_xanmod.perf

68 packages built:
linuxPackages_xanmod.acpi_call linuxPackages_xanmod.akvcam linuxPackages_xanmod.asus-wmi-sensors linuxPackages_xanmod.batman_adv linuxPackages_xanmod.bbswitch linuxPackages_xanmod.bcc linuxPackages_xanmod.bpftrace linuxPackages_xanmod.broadcom_sta linuxPackages_xanmod.can-isotp linuxPackages_xanmod.chipsec linuxPackages_xanmod.cpupower linuxPackages_xanmod.cryptodev linuxPackages_xanmod.ddcci-driver linuxPackages_xanmod.digimend linuxPackages_xanmod.ena linuxPackages_xanmod.evdi linuxPackages_xanmod.facetimehd linuxPackages_xanmod.fwts-efi-runtime linuxPackages_xanmod.gcadapter-oc-kmod linuxPackages_xanmod.hid-nintendo linuxPackages_xanmod.hyperv-daemons linuxPackages_xanmod.intel-speed-select linuxPackages_xanmod.isgx linuxPackages_xanmod.it87 linuxPackages_xanmod.jool linux_xanmod linuxPackages_xanmod.mba6x_bl linuxPackages_xanmod.mbp2018-bridge-drv linuxPackages_xanmod.mwprocapture linuxPackages_xanmod.netatop linuxPackages_xanmod.nvidia_x11 linuxPackages_xanmod.nvidia_x11_beta linuxPackages_xanmod.nvidia_x11_legacy390 linuxPackages_xanmod.nvidiabl linuxPackages_xanmod.oci-seccomp-bpf-hook linuxPackages_xanmod.openrazer linuxPackages_xanmod.ply linuxPackages_xanmod.r8168 linuxPackages_xanmod.rtl8192eu linuxPackages_xanmod.rtl8812au linuxPackages_xanmod.rtl8814au linuxPackages_xanmod.rtl8821au linuxPackages_xanmod.rtl8821ce linuxPackages_xanmod.rtl8821cu linuxPackages_xanmod.rtl88x2bu linuxPackages_xanmod.rtl88xxau-aircrack linuxPackages_xanmod.rtw88 linuxPackages_xanmod.sysdig linuxPackages_xanmod.system76 linuxPackages_xanmod.system76-acpi linuxPackages_xanmod.system76-io linuxPackages_xanmod.systemtap linuxPackages_xanmod.tmon linuxPackages_xanmod.tp_smapi linuxPackages_xanmod.turbostat linuxPackages_xanmod.tuxedo-keyboard linuxPackages_xanmod.usbip linuxPackages_xanmod.v4l2loopback linuxPackages_xanmod.v86d linuxPackages_xanmod.vendor-reset linuxPackages_xanmod.vhba linuxPackages_xanmod.virtualbox linuxPackages_xanmod.virtualboxGuestAdditions linuxPackages_xanmod.x86_energy_perf_policy linuxPackages_xanmod.xpadneo linuxPackages_xanmod.zenpower linuxPackages_xanmod.zfs linuxPackages_xanmod.zfsUnstable
```
LGTM

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
