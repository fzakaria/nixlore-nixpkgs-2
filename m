From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udict: init at 0.1.2
Date: Sun, 05 Mar 2023 12:03:28 +0000
Message-ID: <219676.rc1125652899@nixpkgs.nixlore.dev>
In-Reply-To: <219676.r1325203866@nixpkgs.nixlore.dev>
References: <219676@nixpkgs.nixlore.dev> <219676.r1325203866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219676#discussion_r1125652899
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/udict/default.nix b/pkgs/tools/networking/udict/default.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, pkg-config
> +, openssl
> +, stdenv

```suggestion
```
