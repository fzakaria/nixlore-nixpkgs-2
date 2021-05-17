From: "drishal" <drishal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation Iso dropping into grub prompt on boot
Date: Mon, 17 May 2021 15:52:04 +0000
Message-ID: <123376.c842436562@nixpkgs.nixlore.dev>
In-Reply-To: <123376@nixpkgs.nixlore.dev>
References: <123376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123376#issuecomment-842436562
X-GitHub-Login: drishal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you just care about booting, I recently successfully installed my AMD P14s using a custom 20.09 ISO with `boot.kernelPackages = pkgs.linuxPackages_5_10;`.

but the thing is, I don't want the issue to get into stable, like say some time from now I want to change the SSD or something and need the 21.05 iso to do the reinstall
