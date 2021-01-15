From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: 0.3.1 -> 0.4.0
Date: Fri, 15 Jan 2021 14:39:19 +0000
Message-ID: <109450.rc558349009@nixpkgs.nixlore.dev>
In-Reply-To: <109450.rc558343097@nixpkgs.nixlore.dev>
References: <109450@nixpkgs.nixlore.dev> <109450.rc558343097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109450#discussion_r558349009
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch/default.nix b/pkgs/tools/package-management/nix-prefetch/default.nix
> @@ -7,7 +7,7 @@ let
>  
>  in stdenv.mkDerivation rec {
>    pname = "nix-prefetch";
> -  version = "0.3.1";
> +  version = "0.4.0";

Oh... wow... that's bad. Updated it, thanks!
