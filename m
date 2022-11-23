From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Wed, 23 Nov 2022 19:16:41 +0000
Message-ID: <200718.c1325551118@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1325551118
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for clarity, aside from "strings are slower", what is the advantage of the `path` construct?

I intentionally avoid them, preferring strings, because of the footguns but seeing all of the effort y'all are dedicating to using paths I'm wondering if there's something I'm out of the loop on.
