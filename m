From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: 1.13.1 -> 1.14.1
Date: Sun, 27 Aug 2023 17:25:26 +0000
Message-ID: <251818.rc1306697602@nixpkgs.nixlore.dev>
In-Reply-To: <251818.patch.5bb1396badb1@nixpkgs.nixlore.dev>
References: <251818@nixpkgs.nixlore.dev> <251818.patch.5bb1396badb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251818#discussion_r1306697602
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/0000-fix-drm-path.patch b/pkgs/os-specific/linux/evdi/0000-fix-drm-path.patch
> @@ -1,31 +0,0 @@
> -diff --git a/module/Makefile b/module/Makefile
> -index fe573de..c8022c8 100644
> ---- a/module/Makefile
> -+++ b/module/Makefile

https://github.com/DisplayLink/evdi/commit/2a8aed3c9a3b52224d16d2676e55c40faa24a471
