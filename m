From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinjection: patch for python3 builds
Date: Wed, 04 May 2022 18:59:28 +0000
Message-ID: <169601.c1117696242@nixpkgs.nixlore.dev>
In-Reply-To: <169601@nixpkgs.nixlore.dev>
References: <169601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169601#issuecomment-1117696242
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it builds a valid static archive...

Result of `nixpkgs-review pr 169601` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- libinjection

Nothing in nixpkgs depends on this. I guess removal would've been fine too, but this is at least an improvement. Thanks!
