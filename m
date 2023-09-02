From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: don't fetch everything when given a hash
Date: Sat, 02 Sep 2023 00:19:55 +0000
Message-ID: <130040.c1703551084@nixpkgs.nixlore.dev>
In-Reply-To: <130040@nixpkgs.nixlore.dev>
References: <130040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130040#issuecomment-1703551084
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should either have been fixed or reverted when such regressions were discovered.. (Edit: Oh, it was discovered rather late.. No tests..?)

Edit: https://github.com/NixOS/nixpkgs/pull/252865
