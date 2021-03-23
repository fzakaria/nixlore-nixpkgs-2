From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam version 1.0.0.68 not available from steam servers (package broken)
Date: Tue, 23 Mar 2021 13:25:23 +0000
Message-ID: <117347.c804900847@nixpkgs.nixlore.dev>
In-Reply-To: <117347@nixpkgs.nixlore.dev>
References: <117347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117347#issuecomment-804900847
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current master has 1.0.0.69.

https://github.com/NixOS/nixpkgs/blob/e31c3509c506dd75149d468e6966810dd9989906/pkgs/games/steam/steam.nix#L5

The bump to 1.0.0.69 happened 3 days ago, it needs some time to reach the unstable channel (which I assume is [what you're looking at](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/games/steam/steam.nix), not [master](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/steam/steam.nix)).
