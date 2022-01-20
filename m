From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: convert single R package DESCRIPTION into a nix derivation
Date: Thu, 20 Jan 2022 17:15:25 +0000
Message-ID: <155752.c1017732669@nixpkgs.nixlore.dev>
In-Reply-To: <155752@nixpkgs.nixlore.dev>
References: <155752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155752#issuecomment-1017732669
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this would be a nice feature for sure. My usecase is so limited (just one package) that it might not be enough so.

If there is a refactor, I thinmk it would be nice to try to converge towards a CLI similar to ./pkgs/misc/vim-plugins/update.py 
it's done by the kakoune and luarocks updater already. This would contribute to unify ecosystem within nixpkgs .
