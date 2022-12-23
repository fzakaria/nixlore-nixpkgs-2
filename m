From: "in-pursuit-of-ash" <in-pursuit-of-ash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualising AArch64 with UEFI - virt-manager complains about insufficient block storage
Date: Fri, 23 Dec 2022 02:38:33 +0000
Message-ID: <175202.c1363556104@nixpkgs.nixlore.dev>
In-Reply-To: <175202@nixpkgs.nixlore.dev>
References: <175202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175202#issuecomment-1363556104
X-GitHub-Login: in-pursuit-of-ash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the wonders of OSS. Half a year later, I've come to need to virtualise UEFI aarch64 again, and this time, OVMF has cross-compiled without any issues and works great, even when overriding stuff.

Not sure whether that's thanks to anyone mentioned here, but I'm really grateful for the nix community. Everything Nix is basically a dream-come-true, and it's great seeing even such obscure issues being solved!
