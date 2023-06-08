From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.glualint: init at 1.24.3
Date: Thu, 08 Jun 2023 01:29:30 +0000
Message-ID: <233112.c1581753981@nixpkgs.nixlore.dev>
In-Reply-To: <233112@nixpkgs.nixlore.dev>
References: <233112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233112#issuecomment-1581753981
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FPtje Thanks for the debugging.  Could you send a PR marking uuagc-cabal and uuagc as now unbroken to the `haskell-updates` branch?  You can ignore the errors in `vector` and `aeson` for now.
