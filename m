From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs tree-sitter packages don't work
Date: Sat, 11 Dec 2021 13:01:45 +0000
Message-ID: <108089.c991635946@nixpkgs.nixlore.dev>
In-Reply-To: <108089@nixpkgs.nixlore.dev>
References: <108089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108089#issuecomment-991635946
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a PR and now it works at least on my NixOS laptop. It would still be nice if we could either utilize the grammars already available in nix, or at least we'd be able to compile them in the derivation instead of just downloading the binaries. I'd be happy if you could try this out and see if it works for you.
