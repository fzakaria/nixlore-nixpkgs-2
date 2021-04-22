From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nheko: 0.8.1 -> 0.8.2
Date: Thu, 22 Apr 2021 15:03:30 +0000
Message-ID: <119962.rc618485412@nixpkgs.nixlore.dev>
In-Reply-To: <119962.patch.2e896fce98a9@nixpkgs.nixlore.dev>
References: <119962@nixpkgs.nixlore.dev> <119962.patch.2e896fce98a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119962#discussion_r618485412
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -30,13 +29,13 @@
>  
>  mkDerivation rec {
>    pname = "nheko";
> -  version = "0.8.1";
> +  version = "0.8.2-RC";

If this is still an RC, now is probably a bit early to bump the nixpkgs version?
