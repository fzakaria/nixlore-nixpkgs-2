From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.gdcm: 3.0.6 -> 3.0.7
Date: Sun, 05 Jul 2020 21:23:34 +0000
Message-ID: <92377.rc449920182@nixpkgs.nixlore.dev>
In-Reply-To: <92377.patch.8831dc3c1afc@nixpkgs.nixlore.dev>
References: <92377@nixpkgs.nixlore.dev> <92377.patch.8831dc3c1afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92377#discussion_r449920182
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -759,6 +759,8 @@ in {
>  
>    fuzzywuzzy = callPackage ../development/python-modules/fuzzywuzzy { };
>  
> +
> +

why move? it was in a better ordered position orginially
