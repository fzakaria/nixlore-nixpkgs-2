From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undefined symbol: __clock_nanosleep, version GLIBC_PRIVATE in glibc-2.30
Date: Sat, 24 Apr 2021 10:04:53 +0000
Message-ID: <117388.c826068604@nixpkgs.nixlore.dev>
In-Reply-To: <117388@nixpkgs.nixlore.dev>
References: <117388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117388#issuecomment-826068604
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I just ran a command under a fresh nix-shell so I have no ideas where caching could happen. There is a /nix/cache, obviously, but I believe it works correctly.
