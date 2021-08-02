From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refactor GHC expressions
Date: Mon, 02 Aug 2021 03:34:04 +0000
Message-ID: <123599.c890686375@nixpkgs.nixlore.dev>
In-Reply-To: <123599@nixpkgs.nixlore.dev>
References: <123599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123599#issuecomment-890686375
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah we should do bog-standard cabal2nix derivations, and everything interestitn will be RTS/wrapper which will include those settings I mentioned.
