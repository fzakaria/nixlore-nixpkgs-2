From: "TristanCacqueray" <TristanCacqueray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc96: bump memory and parallel
Date: Mon, 27 Mar 2023 20:56:18 +0000
Message-ID: <223284.c1485849190@nixpkgs.nixlore.dev>
In-Reply-To: <223284@nixpkgs.nixlore.dev>
References: <223284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223284#issuecomment-1485849190
X-GitHub-Login: TristanCacqueray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann That's good to know. For what it's worth, I had cabal working two weeks ago with [this flake](https://github.com/podenv/hspkgs/blob/4662e1524d9ad208059b7c0458d57fad98e5ba41/flake.nix#L383-L494). I didn't knew about `configuration-ghc-9.6.x.nix`, next time I'll make the override here instead, it's much easier :)

Thank you for the review!
