From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: add myself as maintainer for a few pkgs
Date: Wed, 17 Feb 2021 02:04:19 +0000
Message-ID: <113322.c780244561@nixpkgs.nixlore.dev>
In-Reply-To: <113322@nixpkgs.nixlore.dev>
References: <113322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113322#issuecomment-780244561
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Please try to keep the packages in this PR building.

I didn't check all the packages here, but I did notice that `haskellPackages.yarn2nix` is currently marked broken.
