From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make tree-sitter grammar list extensible
Date: Mon, 14 Mar 2022 08:32:56 +0000
Message-ID: <159319.c1066509173@nixpkgs.nixlore.dev>
In-Reply-To: <159319@nixpkgs.nixlore.dev>
References: <159319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159319#issuecomment-1066509173
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so this makes it inconvenient to test out new grammars locally without upstreaming to Nixpkgs.

What’s wrong with just adding the grammars to nixpkgs and using the local checkout? Unless you really don’t want to upstream the grammar.
