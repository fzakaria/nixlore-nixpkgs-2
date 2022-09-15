From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.miso: unbreak
Date: Thu, 15 Sep 2022 15:21:38 +0000
Message-ID: <191343.c1248252890@nixpkgs.nixlore.dev>
In-Reply-To: <191343@nixpkgs.nixlore.dev>
References: <191343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191343#issuecomment-1248252890
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, thanks!

In the future, you can run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh` to actually unbreak the package as well.  That makes it slightly easier for us.
