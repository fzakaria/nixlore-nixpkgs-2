From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: merge `env` in body of derivation
Date: Thu, 31 Aug 2023 18:11:00 +0000
Message-ID: <252611.c1701533459@nixpkgs.nixlore.dev>
In-Reply-To: <252611@nixpkgs.nixlore.dev>
References: <252611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252611#issuecomment-1701533459
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the classic shallow `//`:

https://nix.dev/recipes/best-practices#updating-nested-attribute-sets
