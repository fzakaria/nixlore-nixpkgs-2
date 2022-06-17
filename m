From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] m4: build offline documentation
Date: Fri, 17 Jun 2022 11:55:54 +0000
Message-ID: <172225.c1158798162@nixpkgs.nixlore.dev>
In-Reply-To: <172225@nixpkgs.nixlore.dev>
References: <172225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172225#issuecomment-1158798162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `autoreconfHook` results in infinity recursion. Actually downloading `config.guess` is not good enough?

Can we copy it from our autoreconf package?
