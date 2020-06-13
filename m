From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] Fix reflex, reflex-dom and dependencies.
Date: Sat, 13 Jun 2020 21:19:37 +0000
Message-ID: <90260.c643679847@nixpkgs.nixlore.dev>
In-Reply-To: <90260@nixpkgs.nixlore.dev>
References: <90260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90260#issuecomment-643679847
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need help on this one. @peti I have run hackage2nix and reflex-dom-core is not being mentioned at all in configuration-hackage2nix.yaml. But still there is a broken flag generated in the hackage-packages.nix expression for reflex-dom-core. Any hints?
