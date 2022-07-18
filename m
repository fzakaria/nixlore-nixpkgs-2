From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flake check mentions cabal2nix in its error message
Date: Mon, 18 Jul 2022 22:28:50 +0000
Message-ID: <181855.c1188386889@nixpkgs.nixlore.dev>
In-Reply-To: <181855@nixpkgs.nixlore.dev>
References: <181855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181855#issuecomment-1188386889
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That‘s right. `nix flake check` is incompatible with ifd. Nothing cabal2nix can do about this.
