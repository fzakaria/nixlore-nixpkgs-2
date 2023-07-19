From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ebusd: new package & module
Date: Wed, 19 Jul 2023 04:38:21 +0000
Message-ID: <243517.c1641398971@nixpkgs.nixlore.dev>
In-Reply-To: <243517@nixpkgs.nixlore.dev>
References: <243517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243517#issuecomment-1641398971
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The content look good to me, however this can't be merged while this is 11 commits.

Could you make this PR only 2 commits, one that initialize the package and one that initialize the module ?
(also it looks like there is some conflicts with master, if you can rebase and fix those as well).

Personally I'm happy to merge when this is 2 commits and ofborg isn't complaining.
