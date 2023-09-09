From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] haskellPackages: update stackage and hackage
Date: Sat, 09 Sep 2023 09:34:53 +0000
Message-ID: <249708.c1712469030@nixpkgs.nixlore.dev>
In-Reply-To: <249708@nixpkgs.nixlore.dev>
References: <249708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249708#issuecomment-1712469030
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raehik @thielema I'm not sure how to help you, but maybe someone from @NixOS/darwin-maintainers would be able to take a look at this.

Let's get ofborg to try building this for us so people can easily see the errors:

@ofborg build haskellPackages.strongweak
@ofborg build haskellPackages.diagrams-core
