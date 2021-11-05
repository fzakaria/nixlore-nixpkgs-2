From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] haskellPackages: update stackage and hackage
Date: Fri, 05 Nov 2021 06:04:34 +0000
Message-ID: <142641.c961648425@nixpkgs.nixlore.dev>
In-Reply-To: <142641@nixpkgs.nixlore.dev>
References: <142641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142641#issuecomment-961648425
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl I've marked `hyper-haskell` as broken because it depends on an insecure version of electron in 316dee0.  Sorry for not giving you the normal full 7 days to respond to https://github.com/NixOS/nixpkgs/pull/142641#issuecomment-957358476.

If this breaks your workflow, please feel free to ping me on a PR to `master` fixing `hyper-haskell` and I'll be happy to quickly merge it in.
