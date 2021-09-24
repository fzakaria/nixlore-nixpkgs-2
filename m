From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sks: 1.1.6 -> unstable-2021-02-04; use ocaml 4.10
Date: Fri, 24 Sep 2021 10:44:04 +0000
Message-ID: <117032.c926528667@nixpkgs.nixlore.dev>
In-Reply-To: <117032@nixpkgs.nixlore.dev>
References: <117032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117032#issuecomment-926528667
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann not sure if that's a good idea but I haven't used SKS in years so I'll leave that decision up to you. As long as it's tested (via the NixOS module) it should be acceptable (I assume most people use it as a standalone key server - that is easier to test and much less likely to break). I've also just opened #139308 to remove myself from `meta.maintainers`. You might want to add yourself if you use it ;)

Sorry for my delayed response and thanks for looking after this package.
