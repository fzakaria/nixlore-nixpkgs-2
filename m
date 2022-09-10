From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firebird: refactor
Date: Sat, 10 Sep 2022 20:06:16 +0000
Message-ID: <189495.c1242797567@nixpkgs.nixlore.dev>
In-Reply-To: <189495@nixpkgs.nixlore.dev>
References: <189495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189495#issuecomment-1242797567
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would we dedupe code if we use a common.nix file?

Not worth it. Already import meta from firebird package.
