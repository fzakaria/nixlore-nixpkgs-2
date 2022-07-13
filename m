From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.hydra: 1.1.1 -> 1.2.0, python310Packages.omegaconf: 2.1.1 -> 2.2.2
Date: Wed, 13 Jul 2022 17:56:18 +0000
Message-ID: <181328.c1183516789@nixpkgs.nixlore.dev>
In-Reply-To: <181328@nixpkgs.nixlore.dev>
References: <181328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181328#issuecomment-1183516789
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably individual PRs should be "logically consistent", or at least not introduce breakage, especially since in this case it's just a question of pushing another commit to bump `antlr` (or use `antlr4_9` instead).
