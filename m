From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: move --enable-deterministic-archives flag into GNU wrapper
Date: Sat, 18 Sep 2021 12:18:49 +0000
Message-ID: <138289.c922268241@nixpkgs.nixlore.dev>
In-Reply-To: <138289@nixpkgs.nixlore.dev>
References: <138289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138289#issuecomment-922268241
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is good enough for now. Will need some additional testing though, as it is a full stdenv rebuild on all platforms now.
