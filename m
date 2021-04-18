From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kissfft: 131 -> 131.1.0
Date: Sun, 18 Apr 2021 18:52:18 +0000
Message-ID: <119758.rc615438953@nixpkgs.nixlore.dev>
In-Reply-To: <119758.patch.722abdd9632b@nixpkgs.nixlore.dev>
References: <119758@nixpkgs.nixlore.dev> <119758.patch.722abdd9632b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119758#discussion_r615438953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kissfft/default.nix b/pkgs/development/libraries/kissfft/default.nix
> @@ -1,45 +1,81 @@
> -{ lib, stdenv
> +{ lib
> +, stdenv
>  , fetchFromGitHub
>  , fetchpatch

```suggestion
```
