From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] mesa: include /run/opengl-driver/lib in gbm path
Date: Fri, 15 Oct 2021 20:39:43 +0000
Message-ID: <141768.r781219309@nixpkgs.nixlore.dev>
In-Reply-To: <141768@nixpkgs.nixlore.dev>
References: <141768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141768#pullrequestreview-781219309
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've tested the Mesa update and pushed it to staging-next (our staging workflow is too slow for Mesa): 5957e9f06466f898cfc1ea4b1611a7b559e103a9

The Mesa commit after the force-push contains unrelated changes: https://github.com/NixOS/nixpkgs/pull/141768/commits/6c846ce7dfe27e29eb7add00dd15b68ef4e74822
You can simply drop the update commit now ;)
