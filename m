From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fujprog: 4.6 -> 4.8
Date: Thu, 08 Oct 2020 19:46:10 +0000
Message-ID: <99995.rc501971529@nixpkgs.nixlore.dev>
In-Reply-To: <99995.patch.6db853ec6f05@nixpkgs.nixlore.dev>
References: <99995@nixpkgs.nixlore.dev> <99995.patch.6db853ec6f05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99995#discussion_r501971529
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/fujprog/default.nix b/pkgs/development/tools/misc/fujprog/default.nix
> @@ -2,19 +2,21 @@
>  , fetchFromGitHub
>  , cmake
>  , pkgconfig
> +, darwin

```suggestion
```
