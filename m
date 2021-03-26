From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxygen: 1.8.20 -> 1.9.1
Date: Fri, 26 Mar 2021 21:13:23 +0000
Message-ID: <117725.rc602588904@nixpkgs.nixlore.dev>
In-Reply-To: <117725.rc602582759@nixpkgs.nixlore.dev>
References: <117725@nixpkgs.nixlore.dev> <117725.rc602582759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117725#discussion_r602588904
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -10,7 +10,7 @@
>  }:
>  
>  rustPlatform.buildRustPackage rec {
> -  pname = "ripgrep";

Oops, indeed; ty.
