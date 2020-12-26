From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix cross-compilation with CGO_ENABLED=1
Date: Sat, 26 Dec 2020 06:02:44 +0000
Message-ID: <107553.c751322341@nixpkgs.nixlore.dev>
In-Reply-To: <107553@nixpkgs.nixlore.dev>
References: <107553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107553#issuecomment-751322341
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I updated the PR. Do we also need some of the `GOHOSTARCH`, `GOHOSTOS`, `GOARM` that were added there?

I think we do.
