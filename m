From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskellPackages: update stackage and hackage
Date: Mon, 26 Sep 2022 15:10:30 +0000
Message-ID: <192852.c1258186846@nixpkgs.nixlore.dev>
In-Reply-To: <192852@nixpkgs.nixlore.dev>
References: <192852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192852#issuecomment-1258186846
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the Haskell language server failure on Darwin just needed a restart of the Hydra job.  It looks like it is now passing.
