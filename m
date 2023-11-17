From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open62541: 1.3.7 -> 1.3.8
Date: Fri, 17 Nov 2023 23:51:05 +0000
Message-ID: <260383.r1738107890@nixpkgs.nixlore.dev>
In-Reply-To: <260383@nixpkgs.nixlore.dev>
References: <260383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260383#pullrequestreview-1738107890
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

# Reviewed points

- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [X] all depending packages build
- [X] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
	- No but the `name` argument to `fetchpatch` fulfils this purpose
- [X] patches that are remotely available are fetched rather than vendored

# nixpkgs-review rev HEAD

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- open62541

Reviewed-by: onemoresuza <onemoresuza@users.noreply.github.com>
