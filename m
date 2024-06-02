From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sun, 02 Jun 2024 22:43:59 +0000
Message-ID: <248547.c2144045119@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-2144045119
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My stance on this is still the same, to reiterate: this alters the way how libraries are resolved at a very central place and I still see no intentions in upstreaming this. Happy to be proven wrong though. I'd like to see feedback from upstream developers, then we'll see how to proceed.

Beforehand, this can of course be maintained in its own repo though.
