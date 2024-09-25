From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages not deterministic
Date: Wed, 25 Sep 2024 22:22:09 +0000
Message-ID: <151347.c2375370776@nixpkgs.nixlore.dev>
In-Reply-To: <151347@nixpkgs.nixlore.dev>
References: <151347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151347#issuecomment-2375370776
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9.12 will be closer or have determinism with a special flag: <https://gitlab.haskell.org/ghc/ghc/-/issues/12935#note_583525>. Going to be interesting how viable it's going to be to enable it globally.
