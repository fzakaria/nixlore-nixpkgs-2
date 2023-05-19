From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-22.11] libcap: backport 2.69 security fixes
Date: Fri, 19 May 2023 23:51:51 +0000
Message-ID: <232537.r1435273469@nixpkgs.nixlore.dev>
In-Reply-To: <232537@nixpkgs.nixlore.dev>
References: <232537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232537#pullrequestreview-1435273469
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `qemu.tests`, `libgcrypt`, `libvirt`, `tor`, `uwsgi`, `bind`, `htop`, `chrony`, `ntp` & `squid`, nixos x86_64.

`pkgsCross.aarch64-multiplatform` & `pkgsStatic` variants build. Builds on aarch64-linux.

Reviewed-by: risicle <risicle@users.noreply.github.com>
