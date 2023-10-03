From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vegeta: 12.11.0 -> 12.11.1
Date: Tue, 03 Oct 2023 14:01:42 +0000
Message-ID: <258715.rc1344159977@nixpkgs.nixlore.dev>
In-Reply-To: <258715.patch.9bb85cc5c840@nixpkgs.nixlore.dev>
References: <258715@nixpkgs.nixlore.dev> <258715.patch.9bb85cc5c840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258715#discussion_r1344159977
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vegeta/default.nix b/pkgs/tools/networking/vegeta/default.nix
> @@ -5,17 +5,17 @@
>  
>  buildGoModule rec {
>    pname = "vegeta";
> -  version = "12.11.0";
> +  version = "12.11.1";
>    rev = "e04d9c0df8177e8633bff4afe7b39c2f3a9e7dea";

What's this rev for?
