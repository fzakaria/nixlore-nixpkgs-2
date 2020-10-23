From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: 8.9 -> 9.2
Date: Fri, 23 Oct 2020 08:41:21 +0000
Message-ID: <101447.rc510728239@nixpkgs.nixlore.dev>
In-Reply-To: <101447.patch.5905080f2aeb@nixpkgs.nixlore.dev>
References: <101447@nixpkgs.nixlore.dev> <101447.patch.5905080f2aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101447#discussion_r510728239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sagelib.nix b/pkgs/applications/science/math/sage/sagelib.nix
> @@ -51,6 +52,8 @@
>  , libbraiding
>  , gmpy2
>  , pplpy
> +, sqlite # FIXME

What needs to be fixed here?
