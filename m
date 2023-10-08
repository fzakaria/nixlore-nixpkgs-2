From: "clr-cera" <clr-cera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candy-icons: init at unstable-2023-12-31
Date: Sun, 08 Oct 2023 16:27:18 +0000
Message-ID: <259294.rc1349742648@nixpkgs.nixlore.dev>
In-Reply-To: <259294.rc1349126056@nixpkgs.nixlore.dev>
References: <259294@nixpkgs.nixlore.dev> <259294.rc1349126056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259294#discussion_r1349742648
X-GitHub-Login: clr-cera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29287,6 +29287,8 @@ with pkgs;
>  
>    caladea = callPackage ../data/fonts/caladea { };
>  
> +  candy-icons = callPackage ../data/icons/candy-icons { };

Thank you for your review! I have made all changes.
