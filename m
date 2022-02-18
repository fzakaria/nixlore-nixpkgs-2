From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/os-specific/linux/virtio_vmmci: init at 0.4.0
Date: Fri, 18 Feb 2022 21:39:11 +0000
Message-ID: <154536.c1045218130@nixpkgs.nixlore.dev>
In-Reply-To: <154536@nixpkgs.nixlore.dev>
References: <154536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154536#issuecomment-1045218130
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let me quickly test all of this by spinning a NixOS VM with this kernel module inside a vmm(4) host, and I'll merge this PR.

`vmm_clock` which landed https://github.com/NixOS/nixpkgs/pull/153923 will be helpful inside vmm too :D - Thanks for looking!!
