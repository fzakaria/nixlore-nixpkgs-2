From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: fix tests on Darwin
Date: Mon, 21 Feb 2022 00:09:02 +0000
Message-ID: <160959.c1046353739@nixpkgs.nixlore.dev>
In-Reply-To: <160959@nixpkgs.nixlore.dev>
References: <160959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160959#issuecomment-1046353739
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However for whatever reason these `AF_UNIX` errors don't surface on Hydra.

Okay then let's go through staging.

@ofborg eval
