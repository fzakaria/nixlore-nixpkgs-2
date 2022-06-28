From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107-ghc923: patch haddock to generate correct source links
Date: Tue, 28 Jun 2022 06:51:09 +0000
Message-ID: <177948.c1168303797@nixpkgs.nixlore.dev>
In-Reply-To: <177948@nixpkgs.nixlore.dev>
References: <177948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177948#issuecomment-1168303797
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

Here's the evaluation with the change from this PR: https://hydra.nixos.org/eval/1769156

Here's the parent evaluation that doesn't contain the change from this PR: https://hydra.nixos.org/eval/1769150

You should hopefully be able to compare these for any differences.  These have both been taken from https://hydra.nixos.org/jobset/nixpkgs/haskell-updates.
