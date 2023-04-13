From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: 0.28.0 -> 0.30.1
Date: Thu, 13 Apr 2023 15:33:15 +0000
Message-ID: <226024.rc1165709797@nixpkgs.nixlore.dev>
In-Reply-To: <226024.patch.944697a24d99@nixpkgs.nixlore.dev>
References: <226024@nixpkgs.nixlore.dev> <226024.patch.944697a24d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226024#discussion_r1165709797
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tektoncd-cli/default.nix b/pkgs/applications/networking/cluster/tektoncd-cli/default.nix
> @@ -2,13 +2,13 @@
>  
>  buildGoModule rec {
>    pname = "tektoncd-cli";
> -  version = "0.28.0";
> +  version = "0.31.1";

Well.. can't do anything correct today.. it's 0.30.1...
