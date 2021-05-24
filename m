From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Mon, 24 May 2021 21:23:15 +0000
Message-ID: <124299.c847345632@nixpkgs.nixlore.dev>
In-Reply-To: <124299@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#issuecomment-847345632
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should [fa01607](https://github.com/NixOS/nixpkgs/commit/fa01607858c4d09ccf549181d7884c349fe73942) be reordered to after [2b7686b](https://github.com/NixOS/nixpkgs/commit/2b7686be9577b7f70158a6bb54ae1c09ec5e4258), so that all intermediate revisions are also buildable?

I guess that's a good idea in case we ever need `git bisect`.
