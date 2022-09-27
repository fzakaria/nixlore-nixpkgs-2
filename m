From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybird: unstable-2022-07-20 -> unstable-2022-08-14, add nixos test
Date: Tue, 27 Sep 2022 20:37:33 +0000
Message-ID: <186990.rc981689941@nixpkgs.nixlore.dev>
In-Reply-To: <186990.rc973638099@nixpkgs.nixlore.dev>
References: <186990@nixpkgs.nixlore.dev> <186990.rc973638099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186990#discussion_r981689941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -8,25 +8,26 @@
> [...]
>  
>    # Remember to update `serenity` too!
>    src = fetchFromGitHub {
>      owner = "awesomekling";
>      repo = "ladybird";
> -    rev = "9e3a1f47d484cee6f23c4dae6c51750af155a8fc";
> -    hash = "sha256-1cPWpPvjM/VcVUEf2k+MvGvTgZ3Fc4LFHZCLh1wU78Y=";
> +    rev = "35a6f69d65fcdb17fb9f84247fe8caf2b49f7c7d";

Please do it right now so that it does not get forgotten.
