From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC: 8.10.4 -> 8.10.5
Date: Sun, 06 Jun 2021 10:52:24 +0000
Message-ID: <125936.c855378573@nixpkgs.nixlore.dev>
In-Reply-To: <125936@nixpkgs.nixlore.dev>
References: <125936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125936#issuecomment-855378573
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like there are some references to `ghc8104` left in your PR, at least in `pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix`.
