From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: rename examples.nix to all.nix, include alias
Date: Mon, 30 May 2022 18:12:28 +0000
Message-ID: <175341.c1141391877@nixpkgs.nixlore.dev>
In-Reply-To: <175341@nixpkgs.nixlore.dev>
References: <175341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175341#issuecomment-1141391877
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like renaming it, because they really *are* just examples. Anything that `parse.nix` will parse is fair game. Shame on `pkgsCross` for making people think otherwise.
