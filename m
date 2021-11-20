From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Sat, 20 Nov 2021 05:50:39 +0000
Message-ID: <146725.rc753638335@nixpkgs.nixlore.dev>
In-Reply-To: <146725.rc753627218@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev> <146725.rc753627218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725#discussion_r753638335
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -424,7 +418,6 @@ in {
>    };

I didn't try booting all the way to Linux. I'll try that now and comment on #145506.
