From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytt: init at 0.30.0
Date: Sat, 28 Nov 2020 20:33:08 +0000
Message-ID: <105071.rc532103578@nixpkgs.nixlore.dev>
In-Reply-To: <105071.patch.608665f526b7@nixpkgs.nixlore.dev>
References: <105071@nixpkgs.nixlore.dev> <105071.patch.608665f526b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105071#discussion_r532103578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28654,5 +28656,4 @@ in
>    cagebreak = callPackage ../applications/window-managers/cagebreak/default.nix {};
>  
>    psftools = callPackage ../os-specific/linux/psftools {};
> -

Please revert this change.
