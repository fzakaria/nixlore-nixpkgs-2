From: "legendofa" <legendofa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anki 2.1.40
Date: Sun, 11 Jul 2021 15:26:26 +0000
Message-ID: <112849.c877820746@nixpkgs.nixlore.dev>
In-Reply-To: <112849@nixpkgs.nixlore.dev>
References: <112849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112849#issuecomment-877820746
X-GitHub-Login: legendofa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about the `anki-bin` package, version `2.1.44`: https://github.com/NixOS/nixpkgs/blob/nixos-21.05/pkgs/games/anki/bin.nix
Maybe it is possible to merge this with `anki` even if it is a dependency.
Edit: I see, `anki-bin` is just a workaround with `undmg`.
