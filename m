From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Sat, 30 Dec 2023 01:07:02 +0000
Message-ID: <253179.rc1438452208@nixpkgs.nixlore.dev>
In-Reply-To: <253179.patch.ccef24c817ee@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev> <253179.patch.ccef24c817ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#discussion_r1438452208
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/salmon/package.nix b/pkgs/by-name/sa/salmon/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +, bzip2
> +, cereal_1_3_2
> +, cmake
> +, curl
> +, fetchFromGitHub
> +, gcc
> +, jemalloc
> +, lbzip2

```suggestion
```
don't think this is required.
