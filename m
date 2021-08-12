From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hasura graphql-engine: 1.0.0 -> 2.0.5
Date: Thu, 12 Aug 2021 14:35:58 +0000
Message-ID: <133621.c897693500@nixpkgs.nixlore.dev>
In-Reply-To: <133621@nixpkgs.nixlore.dev>
References: <133621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133621#issuecomment-897693500
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

will do 1 & 2 tomorrow or so, thanks! yes they are generated with cabal2nix. I also touched the versions and added myself to maintainers. should all of this happen in `configuration-common.nix` ?
3. I don't know. it is a weird "bug", and I'm no big haskell expert. I wanted to get rid of it and ideally fix it upstream anyway. If someone can take a look why it fails I would really appreciate it. otherwise I will try to figure it out on my own :)
4. I don't know anyone upstream. the issue tracker seems pretty "full" But I can try to find an issue or create one if I can't find one.
