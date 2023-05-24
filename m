From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune_3: 3.7.1 -> 3.8.1
Date: Wed, 24 May 2023 17:12:02 +0000
Message-ID: <233595.c1561637709@nixpkgs.nixlore.dev>
In-Reply-To: <233595@nixpkgs.nixlore.dev>
References: <233595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233595#issuecomment-1561637709
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably expose `codesign` in PATH on darwin e.g. https://github.com/nix-ocaml/nix-overlays/blob/master/ocaml/default.nix#L639-L643
