From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Sun, 29 Aug 2021 23:51:42 +0000
Message-ID: <120015.rc698090328@nixpkgs.nixlore.dev>
In-Reply-To: <120015.rc694663498@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.rc694663498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r698090328
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng-tool.nix b/pkgs/build-support/kernel/make-initrd-ng-tool.nix
> @@ -0,0 +1,10 @@
> +{ rustPlatform }:

TIL, will do.
