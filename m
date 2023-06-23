From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/system: move toLosslessStringMaybe into lib/tests
Date: Fri, 23 Jun 2023 09:07:45 +0000
Message-ID: <239132.c1603973377@nixpkgs.nixlore.dev>
In-Reply-To: <239132@nixpkgs.nixlore.dev>
References: <239132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239132#issuecomment-1603973377
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we do a deprecation period for `lib.systems.toLosslessStringMaybe`? It might have out-of-tree users.

It was added just last week in https://github.com/NixOS/nixpkgs/commit/5ff6f51c1c8645d6fad1f95b28195f5a63f520e5
