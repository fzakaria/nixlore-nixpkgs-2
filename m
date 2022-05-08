From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrmt: init at 1.8, 1.8 -> unstable-04-24
Date: Sun, 08 May 2022 23:28:29 +0000
Message-ID: <163400.rc867555620@nixpkgs.nixlore.dev>
In-Reply-To: <163400.patch.a9742ee2f673@nixpkgs.nixlore.dev>
References: <163400@nixpkgs.nixlore.dev> <163400.patch.a9742ee2f673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163400#discussion_r867555620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32574,6 +32574,10 @@ with pkgs;
>      trilinos = trilinos-mpi;
>    };
>  
> +  ### SCIENCE / ENGINEERING

Other categories have usually one or two head lines. I don't think science needs to many of them.
