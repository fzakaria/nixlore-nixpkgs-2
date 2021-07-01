From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-secrets: 3.7.0 -> 3.8.1
Date: Thu, 01 Jul 2021 00:09:00 +0000
Message-ID: <128805.rc661886646@nixpkgs.nixlore.dev>
In-Reply-To: <128805.patch.d09e4efd1caf@nixpkgs.nixlore.dev>
References: <128805@nixpkgs.nixlore.dev> <128805.patch.d09e4efd1caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128805#discussion_r661886646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix
> @@ -2,7 +2,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "helm-secrets";
> -  version = "3.7.0";
> +  version = "3.8.1";
>  
>    src = fetchFromGitHub {
>      owner = "jkroepke";

Missing hash update.
