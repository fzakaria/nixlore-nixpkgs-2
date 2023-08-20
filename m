From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [staging] perl: 5.36.0 -> 5.38.0
Date: Sun, 20 Aug 2023 08:14:45 +0000
Message-ID: <241848.c1685221133@nixpkgs.nixlore.dev>
In-Reply-To: <241848@nixpkgs.nixlore.dev>
References: <241848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241848#issuecomment-1685221133
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp Was there an incompatibility with `enableParallelBuilding` from the other changes? As far as I know, Perl still supports parallel builds with `make -jN` according to [various build instructions](https://github.com/search?q=repo%3APerl%2Fperl5+%22+-j%22+NOT+language%3APerl+NOT+language%3AShell+&type=code).
