From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.gi-gtk-declarative: fix build by disabling tests
Date: Mon, 22 Jun 2020 01:23:47 +0000
Message-ID: <91237.c647215056@nixpkgs.nixlore.dev>
In-Reply-To: <91237@nixpkgs.nixlore.dev>
References: <91237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91237#issuecomment-647215056
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@balsoft Can you rebase this on `haskell-updates`, and remove the relevant packages from the `broken` list in `configuration-hackage2nix.yaml`?
