From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sml: init at 24d762d
Date: Sat, 08 Oct 2022 22:15:23 +0000
Message-ID: <194815.rc990701347@nixpkgs.nixlore.dev>
In-Reply-To: <194815.patch.1a4173a64c1b@nixpkgs.nixlore.dev>
References: <194815@nixpkgs.nixlore.dev> <194815.patch.1a4173a64c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194815#discussion_r990701347
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost-ext/boost-sml/default.nix b/pkgs/development/libraries/boost-ext/boost-sml/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv
> +, lib
> +, cmake
> +, gcc

gcc is unused
```suggestion
```
