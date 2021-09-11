From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl_2_1_8: init at 2.1.8
Date: Sat, 11 Sep 2021 14:17:56 +0000
Message-ID: <137110.rc706618719@nixpkgs.nixlore.dev>
In-Reply-To: <137110.patch.05020744fbe4@nixpkgs.nixlore.dev>
References: <137110@nixpkgs.nixlore.dev> <137110.patch.05020744fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137110#discussion_r706618719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12372,6 +12372,7 @@ with pkgs;
>    sbcl_2_0_9 = callPackage ../development/compilers/sbcl/2.0.9.nix {};

Can we remove some of the older versions?
