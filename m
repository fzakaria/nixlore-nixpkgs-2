From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lfs: init at 1.0.0
Date: Sun, 10 Oct 2021 14:46:39 +0000
Message-ID: <141178.rc725650497@nixpkgs.nixlore.dev>
In-Reply-To: <141178.patch.e094fbf2960b@nixpkgs.nixlore.dev>
References: <141178@nixpkgs.nixlore.dev> <141178.patch.e094fbf2960b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141178#discussion_r725650497
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/lfs/default.nix b/pkgs/tools/filesystems/lfs/default.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, stdenv
> +, pkgs

```suggestion
```
These function arguments are not referenced anywhere.
