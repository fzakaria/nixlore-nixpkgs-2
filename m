From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.lib.makePackageSet: all-cabal-hashes can be a directory
Date: Wed, 24 Aug 2022 21:08:19 +0000
Message-ID: <188203.c1226351287@nixpkgs.nixlore.dev>
In-Reply-To: <188203@nixpkgs.nixlore.dev>
References: <188203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188203#issuecomment-1226351287
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this function is only useful with ifd I don‘t believe it will affect anything on hydra. So no staging required.
