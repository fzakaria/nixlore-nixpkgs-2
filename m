From: "TilCreator" <TilCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pixcat: init at 0.1.4
Date: Sat, 05 Mar 2022 20:39:38 +0000
Message-ID: <162556.c1059828307@nixpkgs.nixlore.dev>
In-Reply-To: <162556@nixpkgs.nixlore.dev>
References: <162556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162556#issuecomment-1059828307
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I myself am a bit confused, I used `nix build .#python310Packages.pixcat` and `nix build .#python39Packages.pixcat` to build and test the binaries. Also the package should work with any Python version above 3.6, the name of the commit is not chosen very well. (And I can replicate the error)
