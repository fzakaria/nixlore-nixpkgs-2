From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] haskellPackages: update stackage and hackage
Date: Sun, 19 Sep 2021 00:35:59 +0000
Message-ID: <138316.c922394312@nixpkgs.nixlore.dev>
In-Reply-To: <138316@nixpkgs.nixlore.dev>
References: <138316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138316#issuecomment-922394312
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obsidian-systems-maintenance

I marked ghcjs as not buildable on Hydra in 3389aab889719 because of https://github.com/NixOS/nixpkgs/pull/137066#issuecomment-922335563.  If you end up fixing this, make sure to remove this line.
