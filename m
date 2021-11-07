From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zydis: 3.1.0 -> 3.2.0
Date: Sun, 07 Nov 2021 17:28:58 +0000
Message-ID: <143253.rc744290582@nixpkgs.nixlore.dev>
In-Reply-To: <143253.patch.ce6dc57db10d@nixpkgs.nixlore.dev>
References: <143253@nixpkgs.nixlore.dev> <143253.patch.ce6dc57db10d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143253#discussion_r744290582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zydis/default.nix b/pkgs/development/libraries/zydis/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    pname = "zydis";
> -  version = "3.1.0";
> +  version = "3.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "zyantific";
>      repo = "zydis";
>      rev = "bfee99f49274a0eec3ffea16ede3a5bda9cda88f";

@ryantm @jbcrail this needs updating.
