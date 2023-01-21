From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with gcc 11
Date: Sat, 21 Jan 2023 21:46:17 +0000
Message-ID: <211776.c1399338766@nixpkgs.nixlore.dev>
In-Reply-To: <211776@nixpkgs.nixlore.dev>
References: <211776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211776#issuecomment-1399338766
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unless it was a security fix or something, i’d push to revert that branch to a version that ...

Nothing in particular, I normally backport updates for leaf packages like nheko. Sorry I didn't pay attention to the aarch64 failure, I guess I assume it was already broken. I'm ok with reverting.
