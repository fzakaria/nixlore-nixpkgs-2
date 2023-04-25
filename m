From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules/installer/sd-card/sd-image-mips64el.nix: init
Date: Tue, 25 Apr 2023 21:40:06 +0000
Message-ID: <194153.c1522455979@nixpkgs.nixlore.dev>
In-Reply-To: <194153@nixpkgs.nixlore.dev>
References: <194153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194153#issuecomment-1522455979
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel boots fine, but I'm having trouble getting the manufacturer's `uboot` to pass the intird to the kernel.  I don't use an initrd on my mips hardware, so I never ran into this problem before.  Investigating.
