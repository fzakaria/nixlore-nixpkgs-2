From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Erlang package set improvements
Date: Wed, 25 Aug 2021 15:29:58 +0000
Message-ID: <135450.c905612550@nixpkgs.nixlore.dev>
In-Reply-To: <135450@nixpkgs.nixlore.dev>
References: <135450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135450#issuecomment-905612550
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, because now it takes a `beam` parameter.
Interesting. If you have time to make a PR, I'm happy to merge it. It might not be the best solution, but something that works is better than something broken.

On a completely different note. I was having a look at the erlang versions and could not figure out why we still have the old erlang_basho_R16 around.
