From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R built with MKL computes incorrect results
Date: Mon, 30 Aug 2021 11:57:15 +0000
Message-ID: <104026.c908280079@nixpkgs.nixlore.dev>
In-Reply-To: <104026@nixpkgs.nixlore.dev>
References: <104026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104026#issuecomment-908280079
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking into this, but it isn't building for me. It says `configure: error: unrecognized option: '-Wl,--no-as-needed'`. Are you using R 4.1.1 yet? Can you share your full `R` `default.nix`?
