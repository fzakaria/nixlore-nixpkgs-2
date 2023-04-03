From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: remove poppler_gi variant
Date: Mon, 03 Apr 2023 21:27:50 +0000
Message-ID: <223577.c1495005289@nixpkgs.nixlore.dev>
In-Reply-To: <223577@nixpkgs.nixlore.dev>
References: <223577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223577#issuecomment-1495005289
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `&& suffix == "glib"` to `withIntrospection`

pr to cabal2nix https://github.com/NixOS/cabal2nix/pull/599
