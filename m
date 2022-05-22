From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: use optional-dependencies instead of extras-require
Date: Sun, 22 May 2022 19:36:08 +0000
Message-ID: <174000.c1133959446@nixpkgs.nixlore.dev>
In-Reply-To: <174000@nixpkgs.nixlore.dev>
References: <174000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174000#issuecomment-1133959446
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, though I'd prefer something shorter like `optional` or `extra`.

So let's quickly bikeshed the name further, but I'd like to have it in 22.05, so backporting doesn't become more messy than necessary.
