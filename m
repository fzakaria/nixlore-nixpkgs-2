From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] KDE Gear 21.04.0
Date: Thu, 03 Jun 2021 16:51:53 +0000
Message-ID: <120514.c854025884@nixpkgs.nixlore.dev>
In-Reply-To: <120514@nixpkgs.nixlore.dev>
References: <120514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120514#issuecomment-854025884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 Is there a way to add a nested alias to `alias.nix`, or do we need to add an alias directly to `qt-packages.nix`?

Not fully sure. Some examples are here https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix#L751 and here https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix#L944

Also I think you missed https://github.com/NixOS/nixpkgs/blob/21.05/pkgs/top-level/all-packages.nix#L17598
