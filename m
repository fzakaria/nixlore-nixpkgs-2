From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubescape: 2.0.156 -> 2.0.158
Date: Fri, 17 Jun 2022 18:36:11 +0000
Message-ID: <178034.rc900420694@nixpkgs.nixlore.dev>
In-Reply-To: <178034.patch.4f04c969ace9@nixpkgs.nixlore.dev>
References: <178034@nixpkgs.nixlore.dev> <178034.patch.4f04c969ace9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178034#discussion_r900420694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kubescape/default.nix b/pkgs/tools/security/kubescape/default.nix
> @@ -6,7 +6,7 @@
>  
>  buildGoModule rec {
>    pname = "kubescape";
> -  version = "2.0.156";
> +  version = "2.0.158";
>  
>    src = fetchFromGitHub {
>      owner = "armosec";

hash needs update
