From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: 0.8.4 -> 0.8.5
Date: Sun, 15 May 2022 10:39:05 +0000
Message-ID: <172988.rc873147758@nixpkgs.nixlore.dev>
In-Reply-To: <172988.rc873113727@nixpkgs.nixlore.dev>
References: <172988@nixpkgs.nixlore.dev> <172988.rc873113727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172988#discussion_r873147758
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dendrite/default.nix b/pkgs/servers/dendrite/default.nix
> @@ -31,8 +32,8 @@ buildGoModule rec {
>    };
>  
>    meta = with lib; {
> -    homepage = "https://matrix.org";
> -    description = "Dendrite is a second-generation Matrix homeserver written in Go!";
> +    homepage = "https://matrix-org.github.io/dendrite";
> +    description = "Second-generation Matrix homeserver written in Go";

Thanks!
