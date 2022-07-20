From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86videointel: Use the `crocus` and `iris` DRI drivers
Date: Wed, 20 Jul 2022 14:01:33 +0000
Message-ID: <180523.c1190326506@nixpkgs.nixlore.dev>
In-Reply-To: <180523@nixpkgs.nixlore.dev>
References: <180523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180523#issuecomment-1190326506
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are the other distros doing? If they didn't drop this drivers we shouldn't either.

ArchLinux ([commits](https://github.com/archlinux/svntogit-packages/commits/packages/xf86-video-intel/trunk)) and Debian ([commits](https://salsa.debian.org/xorg-team/driver/xserver-xorg-video-intel/-/commits/debian-unstable)) have them in repos, but stalled in the 2021 git commit, without any further patching like this.
