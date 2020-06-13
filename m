From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.path-io: Instability in cabal2nix hash?
Date: Sat, 13 Jun 2020 20:58:24 +0000
Message-ID: <90255.c643677403@nixpkgs.nixlore.dev>
In-Reply-To: <90255@nixpkgs.nixlore.dev>
References: <90255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90255#issuecomment-643677403
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized this also the reason for the build failure that we have on stack right now. (see https://hydra.nixos.org/build/122143838)
So fixing this would be a really good idea.
