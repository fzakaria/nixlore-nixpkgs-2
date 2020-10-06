From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multilockscreen: init at 1.0.0
Date: Tue, 06 Oct 2020 03:15:35 +0000
Message-ID: <99688.r502554538@nixpkgs.nixlore.dev>
In-Reply-To: <99688@nixpkgs.nixlore.dev>
References: <99688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99688#pullrequestreview-502554538
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Builds fine with `nix-build -A multilockscreen https://github.com/kylesferrazza/nixpkgs/archive/fix-99637.tar.gz` on my NixOS but I didn't test it.

Nix expressions look pretty good to my amateur eyes but there are a couple of tweaks I'd suggest.

I don't have merge privs so this is about all I can do.
