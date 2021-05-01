From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: fix build with GCC 10
Date: Sat, 01 May 2021 18:06:40 +0000
Message-ID: <121387.r649806601@nixpkgs.nixlore.dev>
In-Reply-To: <121387@nixpkgs.nixlore.dev>
References: <121387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121387#pullrequestreview-649806601
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 121387 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  7 packages built:

- libvmi
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- qubes-core-vchan-xen
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- xen-light (xenPackages.xen-light ,xenPackages.xen_4_10-light ,xen_4_10-light)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_10-slim ,xen_4_10-slim)

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
