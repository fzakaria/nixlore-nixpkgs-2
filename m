From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists: add `takeWhile` and `dropWhile`
Date: Mon, 17 Jul 2023 12:58:50 +0000
Message-ID: <218106.c1638093040@nixpkgs.nixlore.dev>
In-Reply-To: <218106@nixpkgs.nixlore.dev>
References: <218106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218106#issuecomment-1638093040
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm closing this.

I believe I have used this at some point, but it was probably because it felt correct in the moment rather than actually being required nor being the optimal solution. I had another think about it, and I agree that this doesn't really make much sense without streams built into nix.
