From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaycwd: 0.0.1 -> 0.0.2
Date: Mon, 18 Oct 2021 14:48:36 +0000
Message-ID: <142093.rc731009732@nixpkgs.nixlore.dev>
In-Reply-To: <142093.patch.5a44d082c803@nixpkgs.nixlore.dev>
References: <142093@nixpkgs.nixlore.dev> <142093.patch.5a44d082c803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142093#discussion_r731009732
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swaycwd/default.nix b/pkgs/tools/wayland/swaycwd/default.nix
> @@ -9,8 +9,8 @@ nimPackages.buildNimPackage {
>      src = fetchFromGitLab {
>        owner = "cab404";
>        repo = "swaycwd";
> -      rev = "aca81695ec2102b9bca6f5bae364f69a8b9d399f";
> -      hash = "sha256-MkyY3wWByQo0l0J28xKDfGtxfazVPRyZHCObl9Fszh4=";
> +      rev = "956611f2ecf6c031137e4df04e1fca4e0c86e98b";

why is this used instead of the v0.0.2 tag?
