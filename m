From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.elpaDevelPackages: init
Date: Mon, 05 Jun 2023 03:09:11 +0000
Message-ID: <235947.c1575974053@nixpkgs.nixlore.dev>
In-Reply-To: <235947@nixpkgs.nixlore.dev>
References: <235947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235947#issuecomment-1575974053
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ###### Description of changes
> 
> Add elpa-devel packages. Related: [nix-community/emacs2nix@91c353e](https://github.com/nix-community/emacs2nix/commit/91c353ef03c98eecae9d484d11ab50ab6fdee778)

The reason I didn't add elpa-devel to nixpkgs at the same time as emacs2nix was because nixpkgs had a bug in dealing with elpa-devel version numbering.
That's since been fixed so this is all good!
