From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ekg-core: 0.1.1.7-r2 -> 0.1.1.7-r3
Date: Sun, 27 Aug 2023 01:39:18 +0000
Message-ID: <251501.c1694541605@nixpkgs.nixlore.dev>
In-Reply-To: <251501@nixpkgs.nixlore.dev>
References: <251501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251501#issuecomment-1694541605
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 If you're personally interested in Haskell-related failures, we have a daily build report for the `haskell-updates` branch (where we do all of the Haskell-related work):

https://github.com/cdepillabout/nix-haskell-updates-status

You may be able to find packages here to fix that are interesting for you.

(Although the past week the build report has been failing because of problems with Hydra, so you may want to take a look again in a week or two, when it will hopefully be working again.)
