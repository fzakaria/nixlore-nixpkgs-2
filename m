From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fiche: init at version 0.9.1
Date: Sun, 20 Dec 2020 13:20:59 +0000
Message-ID: <101469.rc546376404@nixpkgs.nixlore.dev>
In-Reply-To: <101469.patch.07d22cf07581@nixpkgs.nixlore.dev>
References: <101469@nixpkgs.nixlore.dev> <101469.patch.07d22cf07581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101469#discussion_r546376404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -142,6 +142,8 @@ in
>  
>    ankisyncd = callPackage ../servers/ankisyncd { };
>  
> +  fiche = callPackage ../servers/fiche { };

It would be great if you could sort this into a fitting category and alphabetically there.
