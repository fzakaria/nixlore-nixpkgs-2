From: "Piturnah" <Piturnah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p haskellPackages.ghcup fails
Date: Fri, 11 Oct 2024 14:07:50 +0000
Message-ID: <212716.c2407494543@nixpkgs.nixlore.dev>
In-Reply-To: <212716@nixpkgs.nixlore.dev>
References: <212716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212716#issuecomment-2407494543
X-GitHub-Login: Piturnah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this be backported to 24.05?

EDIT: Actually, on unstable, I'm still not building with
```
error: Package ‘haskus-utils-variant-3.5’ in /nix/store/ckvn0n19hy6lxgf6ws6l6d436041b1wj-unstable/unstable/pkgs/development/haskell-modules/hackage-packages.nix:144254 is marked as broken, refusing to evaluate.
```
