From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.12.12 -> 5.12.13
Date: Thu, 24 Jun 2021 03:54:00 +0000
Message-ID: <127977.c867314383@nixpkgs.nixlore.dev>
In-Reply-To: <127977@nixpkgs.nixlore.dev>
References: <127977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127977#issuecomment-867314383
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kernelPatches.rtnetlink_fix_regression_in_bridge_vlan_configuration` should be removed from `pkgs/top-level/all-packages.nix` for this package.
