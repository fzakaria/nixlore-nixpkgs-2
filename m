From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.tpm2-pytss
Date: Wed, 30 Aug 2023 02:47:41 +0000
Message-ID: <252023.c1698408575@nixpkgs.nixlore.dev>
In-Reply-To: <252023@nixpkgs.nixlore.dev>
References: <252023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252023#issuecomment-1698408575
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lugeha Unless I'm mistaken, that was the fix applied by #245139 — first patch in the list here: https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/development/python-modules/tpm2-pytss/default.nix
> 
> https://github.com/NixOS/nixpkgs/blob/cddebdb60de376c1bdb7a4e6ee3d98355453fe56/pkgs/development/python-modules/tpm2-pytss/default.nix#L33-L43

It only add on L207, not on L187
