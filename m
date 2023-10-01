From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexmark-aex: init at 1.0
Date: Sun, 01 Oct 2023 00:04:57 +0000
Message-ID: <257224.rc1342021580@nixpkgs.nixlore.dev>
In-Reply-To: <257224@nixpkgs.nixlore.dev>
References: <257224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257224#discussion_r1342021580
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/oildev.nix b/pkgs/development/misc/resholve/oildev.nix
> @@ -44,6 +45,7 @@ rec {
>      };
>      # just for submodule IIRC
>      nativeBuildInputs = [ git ];
> +    #buildInputs = [ yajl ];

```suggestion
```
