From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn2nix: handle codeload.github.com uris in IFD mode
Date: Wed, 06 Oct 2021 12:14:36 +0000
Message-ID: <136922.c936121035@nixpkgs.nixlore.dev>
In-Reply-To: <136922@nixpkgs.nixlore.dev>
References: <136922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136922#issuecomment-936121035
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

researching a bit more, I discovered this https://github.com/nix-community/yarn2nix/pull/130
which landed in nixpkgs https://github.com/NixOS/nixpkgs/commit/32c9918ba67abaf828e7060ea05a6c0f2fa403b9#diff-823228bb7e0ea348c2c8a4149f6c51b476744555e312298d5ac909462d686c9b
reading the code again it seems this was working at some point.
I don't see any problem with the current code though.
Do you have by any chance a package where this can be tested ?
