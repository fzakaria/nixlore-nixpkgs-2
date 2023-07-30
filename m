From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU Firefox Wayland [GFX1-]: No GPUs detected via PCI [GFX1-]: glxtest: process failed (received signal 11)
Date: Sun, 30 Jul 2023 23:07:34 +0000
Message-ID: <202454.c1657288191@nixpkgs.nixlore.dev>
In-Reply-To: <202454@nixpkgs.nixlore.dev>
References: <202454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202454#issuecomment-1657288191
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen @hedning do either of you have an opinion on whether NixOS should provide a newer version of egl-wayland than the nvidia driver bundles? Or on whether we should perhaps add a proper option for nvidia-vaapi instead?

I'd be happy to do the work to write a PR for either, I maintain this downstream anyway.
