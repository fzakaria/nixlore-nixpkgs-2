From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mold: 0.9.2 -> 0.9.3, apply patch: "Intercept all invocations of ld, ld.gold or ld.lld"
Date: Wed, 28 Jul 2021 16:23:36 +0000
Message-ID: <131830.rc678462692@nixpkgs.nixlore.dev>
In-Reply-To: <131830.rc678429628@nixpkgs.nixlore.dev>
References: <131830@nixpkgs.nixlore.dev> <131830.rc678429628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131830#discussion_r678462692
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv

Fixed, ty.
