From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.package-list: dont report broken packages to Hackage
Date: Sat, 15 Jul 2023 16:21:53 +0000
Message-ID: <243601.c1636815679@nixpkgs.nixlore.dev>
In-Reply-To: <243601@nixpkgs.nixlore.dev>
References: <243601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243601#issuecomment-1636815679
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a rule that applies outside of haskell packages too, so that Repology should ignore packages with `"hydraPlatforms": []`? Or is in general `broken` the better attribute?
