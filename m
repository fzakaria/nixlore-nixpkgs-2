From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.1.2 -> 2.1.5
Date: Sat, 30 Oct 2021 07:43:05 +0000
Message-ID: <143273.rc739622148@nixpkgs.nixlore.dev>
In-Reply-To: <143273.patch.4eb923fc9946@nixpkgs.nixlore.dev>
References: <143273@nixpkgs.nixlore.dev> <143273.patch.4eb923fc9946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143273#discussion_r739622148
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -2,15 +2,15 @@
>  
>  buildGoModule rec {
>    pname = "argocd";
> -  version = "2.1.2";
> +  version = "2.1.5";
>    commit = "7af9dfb3524c13e941ab604e36e49a617fe47d2e";

Oh I just noticed that this needs an update too...
