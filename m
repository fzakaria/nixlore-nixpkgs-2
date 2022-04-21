From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testVersion: move from trivial-builders.nix
Date: Thu, 21 Apr 2022 09:15:49 +0000
Message-ID: <169449.rc854966962@nixpkgs.nixlore.dev>
In-Reply-To: <169449.patch.f1c7f19e4919@nixpkgs.nixlore.dev>
References: <169449@nixpkgs.nixlore.dev> <169449.patch.f1c7f19e4919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169449#discussion_r854966962
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/arch-install-scripts/default.nix b/pkgs/tools/misc/arch-install-scripts/default.nix
> @@ -6,7 +6,7 @@
>  , coreutils
>  , gawk
>  , gnum4
> -, testVersion
> +, testers

Unused.
