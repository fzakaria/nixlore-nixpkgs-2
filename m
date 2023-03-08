From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghcHEAD: 9.7.20221224 -> 9.7.20230217
Date: Wed, 08 Mar 2023 06:53:18 +0000
Message-ID: <217168.r1330051303@nixpkgs.nixlore.dev>
In-Reply-To: <217168@nixpkgs.nixlore.dev>
References: <217168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217168#pullrequestreview-1330051303
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nevermind my previous review.  The output of `ghcjs` [does not fall within the `asm.js` subset of javascript](https://github.com/ghcjs/ghcjs/issues/53).

LGTM.

Reviewed-by: ghost <ghost@users.noreply.github.com>
