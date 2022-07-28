From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm: 3.9.1 -> 3.9.3
Date: Thu, 28 Jul 2022 20:08:20 +0000
Message-ID: <183449.rc932625851@nixpkgs.nixlore.dev>
In-Reply-To: <183449.patch.623192327f8e@nixpkgs.nixlore.dev>
References: <183449@nixpkgs.nixlore.dev> <183449.patch.623192327f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183449#discussion_r932625851
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -2,14 +2,14 @@
>  
>  buildGoModule rec {
>    pname = "kubernetes-helm";
> -  version = "3.9.1";
> +  version = "3.9.2";
>    gitCommit = "a7c043acb5ff905c261cfdc923a35776ba5e66e4";

git commit needs to be updated
