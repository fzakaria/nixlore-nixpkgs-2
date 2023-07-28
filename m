From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitoolPackages.new-engine: A62 -> A71
Date: Fri, 28 Jul 2023 18:07:23 +0000
Message-ID: <240420.c1656125734@nixpkgs.nixlore.dev>
In-Reply-To: <240420@nixpkgs.nixlore.dev>
References: <240420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240420#issuecomment-1656125734
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theoretically the `A` in the version number of the new-engine variant stands for `alpha`, but on the other hand the old engine hasn't [seen an update in 3 years](https://github.com/LongSoft/UEFITool/releases/tag/0.28.0). Not sure if people are still using it. It's not really much of a hassle to keep it, so I figured I'd leave it in until the devs condider the new engine to no longer be "alpha".
