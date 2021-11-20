From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Sat, 20 Nov 2021 06:44:59 +0000
Message-ID: <146725.rc753642593@nixpkgs.nixlore.dev>
In-Reply-To: <146725.rc753627218@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev> <146725.rc753627218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725#discussion_r753642593
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -424,7 +418,6 @@ in {
>    };

It worked fine with the U-Boot from #145506. I'm happy to have that merged and rebase this PR.
