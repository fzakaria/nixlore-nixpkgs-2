From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.0.1
Date: Tue, 01 Dec 2020 07:53:31 +0000
Message-ID: <105520.rc533133290@nixpkgs.nixlore.dev>
In-Reply-To: <105520.patch.8c49bed73dc9@nixpkgs.nixlore.dev>
References: <105520@nixpkgs.nixlore.dev> <105520.patch.8c49bed73dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105520#discussion_r533133290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23802,6 +23804,8 @@ in
>  
>    curaByDagoma = callPackage ../applications/misc/curabydagoma { };
>  
> +  ideamaker = callPackage ../applications/misc/ideamaker { };

This is not sorter alphabetically.
