From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hail: Drop obsolete module
Date: Fri, 08 Sep 2023 19:34:10 +0000
Message-ID: <254078.rc1320261410@nixpkgs.nixlore.dev>
In-Reply-To: <254078.rc1320248775@nixpkgs.nixlore.dev>
References: <254078@nixpkgs.nixlore.dev> <254078.rc1320248775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254078#discussion_r1320261410
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

@cdepillabout Thanks for the info.

The derivation is marked as `broken` in fb7f15954436c4aa0c676cf95cf4206215cf6898, so it's been failing to build since at least 8 months ago.
