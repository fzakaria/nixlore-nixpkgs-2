From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.wide-word: unbreak
Date: Tue, 08 Jun 2021 14:00:29 +0000
Message-ID: <126210.c856794550@nixpkgs.nixlore.dev>
In-Reply-To: <126210@nixpkgs.nixlore.dev>
References: <126210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126210#issuecomment-856794550
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We primarily communicate in #haskell:nixos.org on Matrix. But you are free to open a new thread on Discourse or an issue here on github.

You mean you would like a github runner for regenerating the package set?

You can just run `maintainers/haskell/scripts/regenerate-hackage-packages.sh`. Only requirement is an installed nix.
