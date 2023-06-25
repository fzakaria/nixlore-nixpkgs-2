From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Sun, 25 Jun 2023 21:57:08 +0000
Message-ID: <234311.rc1241297991@nixpkgs.nixlore.dev>
In-Reply-To: <234311@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#discussion_r1241297991
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/rust-1.70-fix.patch b/pkgs/os-specific/linux/kernel/rust-1.70-fix.patch
> @@ -0,0 +1,78 @@
> +From 496a1b061691f01602aa63d2a8027cf3020d4bb8 Mon Sep 17 00:00:00 2001
> +From: Hector Martin <marcan@marcan.st>
> +Date: Sat, 17 Jun 2023 22:08:29 +0900
> +Subject: [PATCH] rust: 1.70 compat hack

Is there a stable URL we could fetchpatch this from?
