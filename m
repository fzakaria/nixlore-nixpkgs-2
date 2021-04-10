From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] openvswitch: 2.13.0 -> 2.13.3, resolving CVE-2020-35498 & CVE-2020-27827
Date: Sat, 10 Apr 2021 19:23:13 +0000
Message-ID: <119070.c817190617@nixpkgs.nixlore.dev>
In-Reply-To: <119070@nixpkgs.nixlore.dev>
References: <119070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119070#issuecomment-817190617
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119070` at 2ade6bc3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages skipped due to time constraints:

- qemu_xen (qemu_xen_4_8)
- qemu_xen-light (qemu_xen_4_8-light)
- qemu_xen_4_10
- qemu_xen_4_10-light
- xen-light (xenPackages.xen-light ,xenPackages.xen_4_8-light ,xen_4_8-light)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_8-slim ,xen_4_8-slim)

  14 packages built successfully:

- gnome3.gnome-boxes
- libguestfs
- libvmi
- openvswitch
- pipework
- python27Packages.guestfs
- python37Packages.guestfs
- python38Packages.guestfs
- qubes-core-vchan-xen
- vagrant
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_8-vanilla ,xen_4_8)
- xen_4_10-light (xenPackages.xen_4_10-light)
- xen_4_10-slim (xenPackages.xen_4_10-slim)
- xen_4_10 (xenPackages.xen_4_10-vanilla)

--------

Result of `nixpkgs-review pr 119070` at 2ade6bc3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- gnome3.gnome-boxes
- libguestfs
- libvmi
- python27Packages.guestfs
- python37Packages.guestfs
- python38Packages.guestfs
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- ...

  2 packages built successfully:

- openvswitch
- pipework
