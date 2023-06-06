From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-fallback-paths.nix: Create an update script
Date: Tue, 06 Jun 2023 12:33:19 +0000
Message-ID: <235463.c1578682439@nixpkgs.nixlore.dev>
In-Reply-To: <235463@nixpkgs.nixlore.dev>
References: <235463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235463#issuecomment-1578682439
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Why not the hydra evaluation ID? It doesn't make sense for the Nix release script to generate a Nixpkgs-specific file..
