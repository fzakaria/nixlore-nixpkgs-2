From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nixos-rebuild fails with memory allocation for gzip -d
Date: Mon, 24 May 2021 05:32:16 +0000
Message-ID: <124215.c846752850@nixpkgs.nixlore.dev>
In-Reply-To: <124215@nixpkgs.nixlore.dev>
References: <124215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124215#issuecomment-846752850
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right running `sudo nix store repair --all` fails with ```error: cannot repair path '/nix/store/*-source.drv'```
