From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Mon, 26 Jun 2023 22:24:02 +0000
Message-ID: <235230.c1608402714@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#issuecomment-1608402714
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So...do we necessary want to be more like GNU config than other things? Starting with the first commit, LLVM and Rust accept the Windows the 4-part way, and I thought that was better, so I went with that.

We could instead modify GNU Config to accept that too, indeed rewrote the thing so getting changes merged for it is indeed possible.
