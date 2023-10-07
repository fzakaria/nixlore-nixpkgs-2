From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nls
Date: Sat, 07 Oct 2023 22:21:54 +0000
Message-ID: <259532.c1751843180@nixpkgs.nixlore.dev>
In-Reply-To: <259532@nixpkgs.nixlore.dev>
References: <259532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259532#issuecomment-1751843180
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@szlend I like this idea, but I'm also not sure how idiomatic this is. The alias could also be added to `pkgs/top-level/aliases.nix`. But then it would not be discoverable on search.nixos.org.
