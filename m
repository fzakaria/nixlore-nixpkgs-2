From: "WizardUli" <WizardUli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang python bindings
Date: Mon, 28 Nov 2022 20:14:42 +0000
Message-ID: <89214.c1329710568@nixpkgs.nixlore.dev>
In-Reply-To: <89214@nixpkgs.nixlore.dev>
References: <89214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89214#issuecomment-1329710568
X-GitHub-Login: WizardUli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still relevant. `python3Packages.clang` and `python3Packages.libclang` mentioned by previous posts no longer seem to exist.

Just reshuffled. See:
https://codeberg.org/Uli/nix-things/src/commit/776519e382c81b136c1d0b10d8c7b52b4acb9192/overlays/cq/python/libclang-python.nix
https://codeberg.org/Uli/nix-things/src/commit/776519e382c81b136c1d0b10d8c7b52b4acb9192/overlays/cq/python/default.nix
