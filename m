From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blitz: fix build for darwin
Date: Sun, 14 Nov 2021 15:45:06 +0000
Message-ID: <145854.rc748872141@nixpkgs.nixlore.dev>
In-Reply-To: <145854.rc748798042@nixpkgs.nixlore.dev>
References: <145854@nixpkgs.nixlore.dev> <145854.rc748798042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145854#discussion_r748872141
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blitz/patch/0001-fix-configure-script-to-detect-boost-dylib-files.patch b/pkgs/development/libraries/blitz/patch/0001-fix-configure-script-to-detect-boost-dylib-files.patch
> @@ -0,0 +1,25 @@
> +From 6456ee7b0185c1edac327f2504efc3037fc578e2 Mon Sep 17 00:00:00 2001

Thank you, this is much cleaner. I've made these changes.
