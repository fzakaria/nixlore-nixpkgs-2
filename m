From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Mon, 08 Mar 2021 10:13:37 +0000
Message-ID: <113940.rc589309638@nixpkgs.nixlore.dev>
In-Reply-To: <113940.rc588867801@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.rc588867801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r589309638
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/0001-nix-diff-for-bee-clef.patch b/pkgs/applications/networking/bee/0001-nix-diff-for-bee-clef.patch
> @@ -0,0 +1,41 @@
> +From b9e5e9787f7f7a357fd872d7ce734900383d6404 Mon Sep 17 00:00:00 2001
> +From: Attila Lendvai <attila@lendvai.name>
> +Date: Sat, 30 Jan 2021 15:24:57 +0100
> +Subject: [PATCH] nix diff for bee-clef
> +
> +---
> + packaging/bee-clef-service | 2 +-
> + packaging/bee-clef.service | 4 ++--

i failed to clean up properly.
