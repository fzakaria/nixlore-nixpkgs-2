From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.0.5 -> 1.0.8
Date: Mon, 08 Jun 2020 22:16:48 +0000
Message-ID: <89848.rc437031740@nixpkgs.nixlore.dev>
In-Reply-To: <89848.patch.25b9f3b3e057@nixpkgs.nixlore.dev>
References: <89848@nixpkgs.nixlore.dev> <89848.patch.25b9f3b3e057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89848#discussion_r437031740
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/default.nix
> @@ -7,7 +7,7 @@ let
>    inherit (poetryLib) isCompatible readTOML moduleName;
>  
>    # Poetry2nix version
> -  version = "1.8.0";
> +  version = "1.9.1";

Is this supposed to be 1.9.2?
