From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beauties: init at 0.0.14
Date: Tue, 29 Dec 2020 03:58:29 +0000
Message-ID: <97476.rc549559453@nixpkgs.nixlore.dev>
In-Reply-To: <97476.patch.85ffe4b727de@nixpkgs.nixlore.dev>
References: <97476@nixpkgs.nixlore.dev> <97476.patch.85ffe4b727de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97476#discussion_r549559453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1937,6 +1937,8 @@ in
>  
>    fileshelter = callPackage ../servers/web-apps/fileshelter { };
>  
> +  beauties = callPackage ../servers/web-apps/beauties { };

Please sort this.
