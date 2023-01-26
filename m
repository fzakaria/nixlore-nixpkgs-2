From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/haskell/test-configurations.nix: support ghcHEAD
Date: Thu, 26 Jan 2023 23:02:56 +0000
Message-ID: <212635.r1271902633@nixpkgs.nixlore.dev>
In-Reply-To: <212635@nixpkgs.nixlore.dev>
References: <212635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212635#pullrequestreview-1271902633
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't think I understand what this PR is trying to do.  I mean, I get that you're trying to use the GHC HEAD version (like 9.7) instead of `ghcHEAD`, but I don't understand why.

Why not just continue to use `ghcHEAD`?

That said, the change does seem reasonable in what it is trying to do, so LGTM.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
